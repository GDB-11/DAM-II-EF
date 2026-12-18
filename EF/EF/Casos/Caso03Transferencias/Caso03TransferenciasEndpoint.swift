import Foundation

extension Caso03 {
    nonisolated enum TransferenciasEndpoint: Endpoint {
        case frecuentes(token: String, limite: Int)
        case transferir(token: String, datos: TransferenciaRequest)

        var baseURL: URL {
            URL(string: "https://appmobile.tech/api")!
        }

        var path: String {
            switch self {
            case .frecuentes: return "transferencias/frecuentes"
            case .transferir: return "transferencias"
            }
        }

        var method: HTTPMethod {
            switch self {
            case .frecuentes: return .get
            case .transferir: return .post
            }
        }

        var headers: [String: String] {
            switch self {
            case .frecuentes(let token, _), .transferir(let token, _):
                return ["Authorization": "Bearer \(token)"]
            }
        }

        var queryItems: [URLQueryItem] {
            switch self {
            case .frecuentes(_, let limite):
                return [URLQueryItem(name: "limite", value: String(limite))]
            case .transferir:
                return []
            }
        }

        var body: (any Encodable & Sendable)? {
            switch self {
            case .frecuentes: return nil
            case .transferir(_, let datos): return datos
            }
        }
    }
}
