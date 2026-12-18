import Foundation

protocol APIClient: Sendable {
    func request<Response: Decodable>(_ endpoint: any Endpoint) async throws -> Response
    func send(_ endpoint: any Endpoint) async throws
}

final class URLSessionAPIClient: APIClient {
    private let session: URLSession
    private let decoder: JSONDecoder
    private let encoder: JSONEncoder
    private let defaultHeaders: [String: String]

    init(
        session: URLSession = .shared,
        decoder: JSONDecoder = JSONDecoder(),
        encoder: JSONEncoder = JSONEncoder(),
        defaultHeaders: [String: String] = ["Accept": "application/json"]
    ) {
        self.session = session
        self.decoder = decoder
        self.encoder = encoder
        self.defaultHeaders = defaultHeaders
    }

    func request<Response: Decodable>(_ endpoint: any Endpoint) async throws -> Response {
        let data = try await perform(endpoint)
        do {
            return try decoder.decode(Response.self, from: data)
        } catch {
            throw NetworkError.decodingFailed(String(describing: error))
        }
    }

    func send(_ endpoint: any Endpoint) async throws {
        _ = try await perform(endpoint)
    }

    private func perform(_ endpoint: any Endpoint) async throws -> Data {
        let request = try endpoint.makeURLRequest(encoder: encoder, defaultHeaders: defaultHeaders)
        let (data, response) = try await load(request)

        guard let http = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }
        guard (200...299).contains(http.statusCode) else {
            throw NetworkError.httpError(statusCode: http.statusCode)
        }
        return data
    }

    private func load(_ request: URLRequest) async throws -> (Data, URLResponse) {
        do {
            return try await session.data(for: request)
        } catch let error as URLError {
            throw NetworkError(error)
        } catch is CancellationError {
            throw NetworkError.cancelled
        } catch {
            throw NetworkError.unknown(error.localizedDescription)
        }
    }
}

enum NetworkError: Error, Equatable {
    case invalidURL
    case noConnection
    case timeout
    case cancelled
    case invalidResponse
    case httpError(statusCode: Int)
    case decodingFailed(String)
    case encodingFailed(String)
    case unknown(String)
}

extension NetworkError {
    init(_ error: URLError) {
        switch error.code {
        case .notConnectedToInternet, .networkConnectionLost, .dataNotAllowed:
            self = .noConnection
        case .timedOut:
            self = .timeout
        case .cancelled:
            self = .cancelled
        default:
            self = .unknown(error.localizedDescription)
        }
    }
}

extension NetworkError: LocalizedError {
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "La dirección del servicio no es válida."
        case .noConnection:
            return "No hay conexión a internet. Revisa tu red e inténtalo de nuevo."
        case .timeout:
            return "El servidor tardó demasiado en responder. Inténtalo de nuevo."
        case .cancelled:
            return "La solicitud se canceló."
        case .invalidResponse:
            return "El servidor respondió algo inesperado."
        case .httpError(let statusCode):
            switch statusCode {
            case 401, 403: return "No tienes permiso para ver esta información."
            case 404: return "No encontramos lo que buscabas."
            case 500...599: return "El servidor tiene un problema. Inténtalo más tarde."
            default: return "Ocurrió un error en el servidor (código \(statusCode))."
            }
        case .decodingFailed, .encodingFailed:
            return "No pudimos procesar la información. Inténtalo más tarde."
        case .unknown:
            return "Ocurrió un error inesperado. Inténtalo de nuevo."
        }
    }
}

enum HTTPMethod: String, Sendable {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case patch = "PATCH"
    case delete = "DELETE"
}

protocol Endpoint: Sendable {
    var baseURL: URL { get }
    var path: String { get }
    var method: HTTPMethod { get }
    var headers: [String: String] { get }
    var queryItems: [URLQueryItem] { get }
    var body: (any Encodable & Sendable)? { get }
}

extension Endpoint {
    var method: HTTPMethod { .get }
    var headers: [String: String] { [:] }
    var queryItems: [URLQueryItem] { [] }
    var body: (any Encodable & Sendable)? { nil }
}

extension Endpoint {
    func makeURLRequest(
        encoder: JSONEncoder = JSONEncoder(),
        defaultHeaders: [String: String] = [:],
        timeout: TimeInterval = 30
    ) throws -> URLRequest {
        let fullURL = baseURL.appending(path: path)
        guard var components = URLComponents(url: fullURL, resolvingAgainstBaseURL: false) else {
            throw NetworkError.invalidURL
        }
        if !queryItems.isEmpty {
            components.queryItems = queryItems
        }
        guard let url = components.url else {
            throw NetworkError.invalidURL
        }

        var request = URLRequest(url: url, timeoutInterval: timeout)
        request.httpMethod = method.rawValue

        let allHeaders = defaultHeaders.merging(headers) { _, endpointValue in endpointValue }
        for (field, value) in allHeaders {
            request.setValue(value, forHTTPHeaderField: field)
        }

        if let body {
            do {
                request.httpBody = try encoder.encode(body)
            } catch {
                throw NetworkError.encodingFailed(String(describing: error))
            }
            if request.value(forHTTPHeaderField: "Content-Type") == nil {
                request.setValue("application/json; charset=UTF-8", forHTTPHeaderField: "Content-Type")
            }
        }
        return request
    }
}
