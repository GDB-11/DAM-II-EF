import Combine

extension Caso04 {
    final class ContactosViewModel: ObservableObject {
        @Published var contactos = [ContactoModel]()

        private var contactosOriginales = [ContactoModel]()
        private let useCase = ObtenerContactosUseCase()
        private let aplicarFavoritos = AplicarFavoritosUseCase()
        private let favoritosStorage: FavoritosStorageUseCaseProtocol

        init(favoritosStorage: FavoritosStorageUseCaseProtocol = FavoritosUserDefaultUseCase()) {
            self.favoritosStorage = favoritosStorage
        }

        func cargar() async {
            contactosOriginales = await useCase.execute()
            actualizar(favoritos: favoritosStorage.getFavoritos())
        }

        func alternarFavorito(de contacto: ContactoModel) {
            var favoritos = favoritosStorage.getFavoritos()
            if favoritos.remove(contacto.numeroCuenta) == nil {
                favoritos.insert(contacto.numeroCuenta)
            }
            favoritosStorage.saveFavoritos(favoritos: favoritos)
            actualizar(favoritos: favoritos)
        }

        private func actualizar(favoritos: Set<String>) {
            contactos = aplicarFavoritos.execute(contactos: contactosOriginales, favoritos: favoritos)
        }
    }
}
