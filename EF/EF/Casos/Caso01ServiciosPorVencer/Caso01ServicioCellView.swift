import SwiftUI

extension Caso01 {
    struct ServicioCellView: View {
        let model: ServicioModel

        var body: some View {
            HStack {
                VStack(alignment: .leading) {
                    Text(model.nombre)
                        .font(.headline)
                    Text("Vence: \(model.vence)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                VStack(alignment: .trailing) {
                    Text(model.monto, format: .number.precision(.fractionLength(2)))
                    Text(textoEstado)
                        .font(.caption)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(colorEstado.opacity(0.2), in: Capsule())
                        .foregroundStyle(colorEstado)
                }
            }
        }

        private var textoEstado: String {
            switch model.estado {
            case .pendiente: return "Pendiente"
            case .porVencer: return "Vence pronto"
            case .pagado: return "Pagado"
            case .vencido: return "Vencido"
            }
        }

        private var colorEstado: Color {
            switch model.estado {
            case .pendiente: return .gray
            case .porVencer: return .orange
            case .pagado: return .green
            case .vencido: return .red
            }
        }
    }
}
