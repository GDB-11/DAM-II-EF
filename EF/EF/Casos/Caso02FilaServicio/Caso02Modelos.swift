import Foundation

extension Caso02 {
    enum EstadoPago {
        case pendiente, pagado, vencido
    }

    struct ServicioModel: Identifiable {
        let id = UUID()
        let nombre: String
        let vence: String
        let monto: String
        let estado: EstadoPago
        var inicial: String { String(nombre.prefix(1)) }
    }
}
