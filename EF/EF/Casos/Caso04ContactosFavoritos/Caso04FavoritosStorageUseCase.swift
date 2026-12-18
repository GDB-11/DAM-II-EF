import Foundation

extension Caso04 {
    protocol FavoritosStorageUseCaseProtocol {
        func getFavoritos() -> Set<String>
        func saveFavoritos(favoritos: Set<String>)
    }

    final class FavoritosUserDefaultUseCase: FavoritosStorageUseCaseProtocol {
        private let favoritosKey = "caso04.favoritos"

        func getFavoritos() -> Set<String> {
            Set(UserDefaults.standard.stringArray(forKey: favoritosKey) ?? [])
        }

        func saveFavoritos(favoritos: Set<String>) {
            UserDefaults.standard.setValue(Array(favoritos), forKey: favoritosKey)
        }
    }
}
