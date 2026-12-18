import Foundation

extension Caso03 {
    nonisolated struct LoginRequest: Encodable, Sendable {
        let dni: String
        let password: String
    }

    nonisolated struct LoginResponse: Decodable, Sendable {
        let token: String
    }

    nonisolated enum LoginEndpoint: Endpoint {
        case login(LoginRequest)

        var baseURL: URL {
            URL(string: "https://appmobile.tech/api/auth")!
        }

        var path: String { "login" }

        var method: HTTPMethod { .post }

        var body: (any Encodable & Sendable)? {
            switch self {
            case .login(let datos): return datos
            }
        }
    }
}
