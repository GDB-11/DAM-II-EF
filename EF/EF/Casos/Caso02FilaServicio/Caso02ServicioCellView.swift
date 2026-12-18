import SwiftUI

extension Caso02 {
    struct ServicioCellView: View {
        let model: ServicioModel

        var body: some View {
            HStack(spacing: 12) {
                ZStack {
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color("primaryButtonColor").opacity(0.12))
                    Text(model.inicial)
                        .font(.system(size: 16, weight: .bold))
                        .foregroundStyle(Color("primaryButtonColor"))
                }
                .frame(width: 40, height: 40)

                VStack(alignment: .leading, spacing: 4) {
                    Text(model.nombre)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(Color("textColor"))
                    Text("Vence: \(model.vence)")
                        .font(.system(size: 12, weight: .regular))
                        .foregroundStyle(.gray)
                }

                Spacer()

                VStack(alignment: .trailing, spacing: 4) {
                    Text(model.monto)
                        .font(.system(size: 16, weight: .bold))
                        .foregroundStyle(Color("textColor"))
                    Text(textoEstado)
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(colorEstado)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(colorEstado.opacity(0.15), in: RoundedRectangle(cornerRadius: 10))
                }
            }
            .padding(.horizontal, 16)
            .frame(height: 72)
            .overlay {
                RoundedRectangle(cornerRadius: 8)
                    .stroke(.gray.opacity(0.2), lineWidth: 1)
            }
        }

        private var textoEstado: String {
            switch model.estado {
            case .pendiente: return "Pendiente"
            case .pagado: return "Pagado"
            case .vencido: return "Vencido"
            }
        }

        private var colorEstado: Color {
            switch model.estado {
            case .pendiente: return .orange
            case .pagado: return .green
            case .vencido: return .red
            }
        }
    }
}
