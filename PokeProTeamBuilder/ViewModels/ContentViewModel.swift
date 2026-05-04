//
//  ViewModel.swift
//  PokeProTeamBuilder
//
//  Created by Dylan Follis on 4/18/26.
//
import SwiftUI
@MainActor
@Observable
class ContentViewModel {

    var isloading = LoadingState.loading
    var data: SampleData = sampleData               // Stores the sample data
    var teams: [Team] = [sampleData.Team]
    /// deletes Teams of pokemon
    /// - Parameter team: PokemonTeam that is to be deleted
    /// - Returns: Bool of successful deletion
    func deleteTeam(team: Team) -> Bool {
        for (idx, mem) in teams.enumerated() {
            if mem.teamID == team.teamID {
                teams.remove(at: idx)
                return true
            }
        }
        return false
    }

    func fetchTeam(teamIdx: Int) async throws {
        isloading = .loading
        let service = PokeAPIService()
        let memberCount = self.teams[teamIdx].members.count
        let dexIDs = self.teams[teamIdx].members.map { $0.pokemon.dexID }
        do {
            try await withThrowingTaskGroup(of: (Int, PokeAPIPokemon).self) { group in
                for idx in 0..<memberCount {
                    group.addTask {
                        let apiPokemon = try await service.getPokemon(id: dexIDs[idx])
                        return (idx, apiPokemon)
                    }
                }

                for try await (idx, pokemon) in group {
                    self.teams[teamIdx].members[idx].pokemon = Pokemon.initfromapi(apiPokemon: pokemon)
                }

                isloading = .loaded
            }
        } catch {
            isloading = .error("Error Loading Teams")
        }

    }
}
