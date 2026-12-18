import Foundation

extension Caso04 {
    struct ContactoModel: Identifiable {
        let id = UUID()
        let numeroCuenta: String
        let nombre: String
        let banco: String
        var esFavorito: Bool
    }
}
