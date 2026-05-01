//
//  View.swift
//  PokeProTeamBuilder
//
//  Created by Dylan Follis on 4/21/26.
//

import SwiftUI

// View extenstions for modifiers
extension View {
    func addDarkBorder(color: Color) -> some View {
        modifier(MatchupBorder(color: color))
    }
    func imageModifier() -> some View {
        modifier(ImageModifier())
    }
}
