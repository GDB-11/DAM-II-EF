import Foundation

extension Caso01 {
    enum EstadoPago {
        case pendiente, porVencer, pagado, vencido
    }

    struct ServicioModel: Identifiable {
        let id = UUID()
        let nombre: String
        let vence: String
        let monto: Double
        let estado: EstadoPago
    }

    struct ServiciosResponse: Decodable {
        let servicios: [ServicioResponse]
    }

    struct ServicioResponse: Decodable {
        let nombre: String
        let vence: String
        let monto: Double
        let pagado: Bool
        let vencido: Bool
        let diasParaVencer: Int

        enum CodingKeys: String, CodingKey {
            case nombre, vence, monto, pagado, vencido
            case diasParaVencer = "dias_para_vencer"
        }
    }
}
