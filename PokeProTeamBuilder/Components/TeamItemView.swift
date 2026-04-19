//
//  TeamItemView.swift
//  PokeProTeamBuilder
//
//  Created by Dylan Follis on 4/9/26.
//

import SwiftUI

struct TeamItemView: View {
    let pokemon: Pokemon?
    var body: some View {
        //checks if a pokemon is in the slot. Displays "Empty Slot" if not
        if let p = pokemon{
            HStack{
                Image("\(p.dexID)")
                VStack{
                    HStack{
                        Text(p.name)
                            .padding(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))
                            .bold()
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    
                    HStack{
                        Text("\(p.type1)".titlized)
                        //checks if the pokemon has a second type
                        if let t2 = p.type2{
                            Text("\(t2)".titlized)
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                        
                }
            }
        } else {
            Text("Empty Slot")
        }
        
    }
}

#Preview {
    TeamItemView(pokemon:sampleData.Pokemon[0])
//    TeamItemView(pokemon:nil)
}
