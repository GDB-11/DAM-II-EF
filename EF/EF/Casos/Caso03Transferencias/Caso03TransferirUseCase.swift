extension Caso03 {
    struct TransferirUseCase {
        func execute(token: String, codigoAlumno: String) async throws -> TransferenciaResponse {
            let datos = TransferenciaRequest(cuentaOrigen: codigoAlumno,
                                             cuentaDestino: "0011-9988",
                                             monto: Double(codigoAlumno.suffix(2)) ?? 0,
                                             concepto: "Alquiler")
            return try await URLSessionAPIClient()
                .request(TransferenciasEndpoint.transferir(token: token, datos: datos))
        }
    }
}
