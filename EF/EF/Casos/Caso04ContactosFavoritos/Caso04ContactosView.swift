import SwiftUI

extension Caso04 {
    struct ContactosView: View {
        @StateObject private var viewModel = ContactosViewModel()

        var body: some View {
            List(viewModel.contactos, id: \.numeroCuenta) { contacto in
                ContactoCellView(model: contacto) {
                    viewModel.alternarFavorito(de: contacto)
                }
            }
            .navigationTitle("Contactos")
            .task {
                await viewModel.cargar()
            }
        }
    }
}
