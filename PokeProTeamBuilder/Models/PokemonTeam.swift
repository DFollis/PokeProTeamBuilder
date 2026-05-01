//
//  PokemonTeam.swift
//  Assignment2Poke
//
//  Created by Dylan Follis on 4/8/26.
//
import Foundation
import SwiftUI

struct PokemonTeam {
    // functionality for multiple teams to be added later
    var teamName: String = "Team"
    let teamID: UUID = UUID()
    var members: [TeamMember] = []
    let MAX_TEAM_SIZE: Int = 6

    /// adds members to the team
    /// - Parameter member: a TeamMember to be added to the team
    /// - Returns: a Bool of whether a member was added or not
    mutating func addTeamMember(member: TeamMember) -> Bool {
        if members.count < MAX_TEAM_SIZE {
            members.append(member)
            return true
        }
        return false
    }

    /// removes a member from the Team
    /// - Parameter member: TeamMember to be removed
    /// - Returns: Bool of successful deletion
    mutating func deleteTeamMember(member: TeamMember) -> Bool {
        // compares the IDs to remove the correct member
        for (idx, mem) in members.enumerated() {
            if mem.id == member.id {
                members.remove(at: idx)
                return true
            }
        }
        return false
    }

    /// removes a member from the Team using IndexSet
    /// - Parameter atOffSets: IndexSet of the member
    mutating func deleteTeamMember(atOffSets: IndexSet) {
        members.remove(atOffsets: atOffSets)
    }

}
