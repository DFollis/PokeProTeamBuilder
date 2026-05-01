//
//  CardModifier.swift
//  PokeProTeamBuilder
//
//  Created by Dylan Follis on 4/21/26.
//
import SwiftUI

// ViewModifier for the Type Matchup View borders. Adds a darker border of whatever color is passed in
struct MatchupBorder: ViewModifier {
    let color: Color
    func body(content: Content) -> some View {
        content
            .border(color.exposureAdjust(-1), width: 5)
            .backgroundStyle(color)
            .cornerRadius(5)
            .shadow(color: .gray, radius: 3)
            .padding()
    }
}

// ViewModifier for Pokemon Images, adding circular gray backgrounds
struct ImageModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(Color(red: 200/255, green: 200/255, blue: 200/255))
            .clipShape(Circle())
    }
}
