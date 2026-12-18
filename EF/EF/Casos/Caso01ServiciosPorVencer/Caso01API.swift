import Foundation

extension Caso01 {
    enum ServiciosEndpoint {
        case listar(token: String, estado: String)
    }

    struct URLSessionAPIClient {
        func request<T: Decodable>(_ endpoint: ServiciosEndpoint) async throws -> T {
            try await Task.sleep(for: .milliseconds(500))
            return try JSONDecoder().decode(T.self, from: Data(Self.respuestaDePrueba.utf8))
        }

        private static let respuestaDePrueba = """
        {
          "servicios": [
            { "nombre": "Luz", "vence": "2026-12-21", "monto": 120.5, "pagado": false, "vencido": false, "dias_para_vencer": 4 },
            { "nombre": "Agua", "vence": "2026-12-20", "monto": 45.9, "pagado": false, "vencido": false, "dias_para_vencer": 3 },
            { "nombre": "Internet", "vence": "2026-12-17", "monto": 99.0, "pagado": false, "vencido": false, "dias_para_vencer": 0 },
            { "nombre": "Gas", "vence": "2026-12-18", "monto": 38.0, "pagado": true, "vencido": false, "dias_para_vencer": 1 },
            { "nombre": "Teléfono", "vence": "2026-12-10", "monto": 59.9, "pagado": false, "vencido": true, "dias_para_vencer": -7 }
          ]
        }
        """
    }
}
