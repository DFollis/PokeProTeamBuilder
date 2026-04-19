//
//  String.swift
//  PokeProTeamBuilder
//
//  Created by Dylan Follis on 4/9/26.
//

// extended the protocol to allow titlized to capitalize just the first letter
extension StringProtocol {
    var titlized: String {
        prefix(1).uppercased() + dropFirst()
    }
}
