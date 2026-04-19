//
//  MatchupInfoView.swift
//  PokeProTeamBuilder
//
//  Created by Dylan Follis on 4/10/26.
//

import SwiftUI

//view shows what defensive matchups the team has
struct MatchupInfoView: View {
    let header: String
    let values: Set<PokemonType>
    let background: Color
    
    var body: some View{
        //splits the set in two to help with display
        let types = Array(values).sorted()
        let half =  types.count/2 == 0 ? 1: types.count/2
        
        GroupBox(content: {
            //makes sure 0 isnt getting passed
            if types.count > 0 {
                let leftSide = types[..<(types.count - half)]
                let rightSide = types[(types.count - half)...]
                HStack{
                    VStack{
                        ForEach(leftSide){ type in
                            Text(type.rawValue.capitalized)
                        }
                    }
                    .frame(maxHeight: .infinity, alignment: .top)
                    VStack{
                        ForEach(rightSide){ type in
                            Text(type.rawValue.capitalized)
                        }
                    }
                    .frame(maxHeight: .infinity, alignment: .top)
                }
            } else {
                //case for none
                Text("None")
            }
            
            
        }, label: {Text(header)})
        .backgroundStyle(background)
    }
    
}

#Preview {
    MatchupInfoView(header: "Test", values: Set(arrayLiteral: .fire, .water, .grass), background: .red)
}
