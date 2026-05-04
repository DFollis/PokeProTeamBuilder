import UIKit

Task {
    let service = PokeAPIService()
    do {
        let pokemonName = try await service.getPokemon(id: 1)
        print(pokemonName)
    } catch {
        print("Network Error")
    }
}
