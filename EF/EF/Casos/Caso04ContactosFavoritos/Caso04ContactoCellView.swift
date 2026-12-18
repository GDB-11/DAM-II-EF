import SwiftUI

extension Caso04 {
    struct ContactoCellView: View {
        let model: ContactoModel
        let alTocarFavorito: () -> Void

        var body: some View {
            HStack {
                VStack(alignment: .leading) {
                    Text(model.nombre)
                        .font(.headline)
                    Text("\(model.banco) · \(model.numeroCuenta)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Button(action: alTocarFavorito) {
                    Image(systemName: model.esFavorito ? "star.fill" : "star")
                }
                .buttonStyle(.borderless)
            }
        }
    }
}
