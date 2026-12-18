extension Caso04 {
    struct AplicarFavoritosUseCase {
        func execute(contactos: [ContactoModel], favoritos: Set<String>) -> [ContactoModel] {
            let marcados = contactos.map { contacto in
                var copia = contacto
                copia.esFavorito = favoritos.contains(contacto.numeroCuenta)
                return copia
            }
            return marcados.filter { $0.esFavorito } + marcados.filter { !$0.esFavorito }
        }
    }
}
