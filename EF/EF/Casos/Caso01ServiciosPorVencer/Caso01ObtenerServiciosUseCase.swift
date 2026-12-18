extension Caso01 {
    struct ObtenerServiciosUseCase {
        var token = "token-de-prueba"

        func execute() async throws -> [ServicioModel] {
            let respuesta: ServiciosResponse = try await URLSessionAPIClient()
                .request(ServiciosEndpoint.listar(token: token, estado: "todos"))
            var modelos = [ServicioModel]()
            for servicio in respuesta.servicios {
                var estado = EstadoPago.pendiente
                if servicio.pagado {
                    estado = .pagado
                } else if servicio.vencido {
                    estado = .vencido
                } else if servicio.diasParaVencer <= 3 {
                    estado = .porVencer
                }
                modelos.append(ServicioModel(nombre: servicio.nombre, vence: servicio.vence,
                                             monto: servicio.monto, estado: estado))
            }
            return modelos.filter { $0.estado == .vencido }
                + modelos.filter { $0.estado != .vencido }
        }
    }
}
