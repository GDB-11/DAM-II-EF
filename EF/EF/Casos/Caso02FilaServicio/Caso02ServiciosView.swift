import SwiftUI

extension Caso02 {
    struct ServiciosView: View {
        private let servicios = [
            ServicioModel(nombre: "Luz", vence: "20 dic", monto: "S/ 120.50", estado: .pendiente),
            ServicioModel(nombre: "Agua", vence: "05 dic", monto: "S/ 45.00", estado: .pagado),
            ServicioModel(nombre: "Internet", vence: "01 dic", monto: "S/ 99.90", estado: .vencido)
        ]

        var body: some View {
            ScrollView {
                LazyVStack(spacing: 16) {
                    ForEach(servicios) { servicio in
                        ServicioCellView(model: servicio)
                    }
                }
                .padding(20)
            }
            .navigationTitle("Servicios")
        }
    }
}

#Preview {
    Caso02.ServiciosView()
}
