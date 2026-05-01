//
//  ViewModel.swift
//  PokeProTeamBuilder
//
//  Created by Dylan Follis on 4/18/26.
//
import SwiftUI

@Observable
class ContentViewModel {

    var data: SampleData = sampleData               // Stores the sample data
    var teams: [PokemonTeam] = [sampleData.Team]

    /// deletes Teams of pokemon
    /// - Parameter team: PokemonTeam that is to be deleted
    /// - Returns: Bool of successful deletion
    func deleteTeam(team: PokemonTeam) -> Bool {
        for (idx, mem) in teams.enumerated() {
            if mem.teamID == team.teamID {
                teams.remove(at: idx)
                return true
            }
        }
        return false
    }
}
