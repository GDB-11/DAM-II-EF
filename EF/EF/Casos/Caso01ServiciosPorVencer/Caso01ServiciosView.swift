import SwiftUI

extension Caso01 {
    struct ServiciosView: View {
        @State private var viewModel = ServiciosViewModel()

        var body: some View {
            List(viewModel.servicios) { servicio in
                ServicioCellView(model: servicio)
            }
            .overlay {
                if viewModel.cargando {
                    ProgressView()
                } else if let mensaje = viewModel.mensajeError {
                    Text(mensaje)
                }
            }
            .navigationTitle("Servicios")
            .task {
                await viewModel.cargar()
            }
        }
    }
}
