//
//  TeamItemView.swift
//  PokeProTeamBuilder
//
//  Created by Dylan Follis on 4/9/26.
//

import SwiftUI

struct TeamItemView: View {
    @State private var model: TeamItemViewModel = TeamItemViewModel()
    let pokemon: Pokemon?
    var body: some View {
        // checks if a pokemon is in the slot. Displays "Empty Slot" if not
        HStack {
            if model.loadingState == .loaded {
                
                Image("\(pokemon!.dexID)")
                    .imageModifier()
                VStack {
                    HStack {
                        Text(model.pokemon!.name)
                            .padding(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))
                            .bold()
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    
                    HStack {
                        Text("\(model.pokemon!.types[0].type.name)".titlized)
                        // checks if the pokemon has a second type
                        if model.pokemon!.types.count > 1 {
                            Text("\(model.pokemon!.types[1].type.name)".titlized)
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    
                }
                
            } else if model.loadingState == .loading {
                Text("Loading Pokemon")
            } else {
                if case .error(let error) = model.loadingState{
                    Text(error)
                }
                    
            }
            
        }
        .task{
            await model.getPokemon(id: pokemon!.dexID)
            print("something")
        }
    }
}

#Preview {
    TeamItemView(pokemon: sampleData.Pokemon[0])
//    TeamItemView(pokemon:nil)
}
