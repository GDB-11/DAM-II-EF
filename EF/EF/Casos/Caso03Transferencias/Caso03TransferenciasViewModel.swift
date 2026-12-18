import Observation

extension Caso03 {
    @Observable
    final class TransferenciasViewModel {
        var dni = ""
        var password = ""
        var codigoAlumno = "I202413435"
        private(set) var token = ""
        private(set) var resultado = ""
        private(set) var cargando = false

        func iniciarSesion() async {
            await ejecutar {
                let respuesta: LoginResponse = try await URLSessionAPIClient()
                    .request(LoginEndpoint.login(LoginRequest(dni: self.dni, password: self.password)))
                self.token = respuesta.token
                return "Sesión iniciada"
            }
        }

        func consultarFrecuentes() async {
            await ejecutar {
                try await URLSessionAPIClient()
                    .send(TransferenciasEndpoint.frecuentes(token: self.token, limite: 5))
                return "Frecuentes respondió correctamente"
            }
        }

        func transferir() async {
            await ejecutar {
                let respuesta = try await TransferirUseCase()
                    .execute(token: self.token, codigoAlumno: self.codigoAlumno)
                return """
                Operación: \(respuesta.numeroOperacion)
                Comisión: \(respuesta.comision)
                Fecha: \(respuesta.fechaHora)
                """
            }
        }

        private func ejecutar(_ accion: () async throws -> String) async {
            cargando = true
            resultado = ""
            do {
                resultado = try await accion()
            } catch {
                resultado = error.localizedDescription
            }
            cargando = false
        }
    }
}
