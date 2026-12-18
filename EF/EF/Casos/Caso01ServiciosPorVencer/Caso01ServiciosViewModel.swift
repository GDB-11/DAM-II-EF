import Observation
import Foundation

extension Caso01 {
    @Observable
    final class ServiciosViewModel {
        private(set) var servicios: [ServicioModel] = []
        private(set) var cargando = false
        private(set) var mensajeError: String?

        private let obtenerServicios = ObtenerServiciosUseCase()

        func cargar() async {
            cargando = true
            mensajeError = nil
            do {
                servicios = try await obtenerServicios.execute()
            } catch {
                mensajeError = error.localizedDescription
            }
            cargando = false
        }
    }
}
