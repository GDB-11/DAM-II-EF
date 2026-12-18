extension Caso04 {
    struct ObtenerContactosUseCase {
        func execute() async -> [ContactoModel] {
            [
                ContactoModel(numeroCuenta: "0011-1111", nombre: "Ana Torres", banco: "BCP", esFavorito: false),
                ContactoModel(numeroCuenta: "0011-2222", nombre: "Bruno Díaz", banco: "BBVA", esFavorito: false),
                ContactoModel(numeroCuenta: "0011-3333", nombre: "Carla Ruiz", banco: "Interbank", esFavorito: false),
                ContactoModel(numeroCuenta: "0011-4444", nombre: "Diego Soto", banco: "Scotiabank", esFavorito: false)
            ]
        }
    }
}
