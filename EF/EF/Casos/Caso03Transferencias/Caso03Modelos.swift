extension Caso03 {
    nonisolated struct TransferenciaRequest: Encodable, Sendable {
        let cuentaOrigen: String
        let cuentaDestino: String
        let monto: Double
        let concepto: String

        enum CodingKeys: String, CodingKey {
            case cuentaOrigen = "cuenta_origen"
            case cuentaDestino = "cuenta_destino"
            case monto, concepto
        }
    }

    nonisolated struct TransferenciaResponse: Decodable, Sendable {
        let numeroOperacion: String
        let comision: Double
        let fechaHora: String

        enum CodingKeys: String, CodingKey {
            case numeroOperacion = "numero_operacion"
            case comision
            case fechaHora = "fecha_hora"
        }
    }
}
