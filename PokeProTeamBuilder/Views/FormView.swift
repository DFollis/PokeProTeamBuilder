//
//  FormView.swift
//  PokeProTeamBuilder
//
//  Created by Dylan Follis on 4/9/26.
//

import SwiftUI

func getTypes() -> Array<PokemonType> {
    var types: Array<PokemonType> = []
    PokemonType.allCases.forEach{ type in
        types.append(type)
    }
    types.sort()
    return types
}

struct FormView: View {
    @State private var term: String = ""
    @State private var type1: PokemonType? = nil
    @State private var type2: PokemonType? = nil
    @State private var includeMythic: Bool = false
    @State private var baseStatTotal: Int = 200
    
    let step = 25
    let range = 175...800
    
    var body: some View {
        NavigationStack{
            Form {
                TextField(text: $term, prompt: Text("Pokemon Name") ){
                    Text("Search")
                }
                Section("Choose Types"){
                    Picker("Type 1", selection: $type1 ){
                        ForEach(PokemonType.allCases){ type in
                            //tag typecasting on the value of the text field
                            Text(type.rawValue.titlized).tag(type as PokemonType?)
                        }
                        
                    }
                    Picker("Type 2", selection: $type2 ){
                        ForEach(PokemonType.allCases){ type in
                            //tag typecasting on the value of the text field
                            Text(type.rawValue.titlized).tag(type as PokemonType?)
                        }
                    }
                    
                }
                Section{
                    //toggle to include Mythical pokemon in search
                    Toggle("Include Mythicals?", isOn: $includeMythic)
                }
                Section{
                    //sets a minium Base Stat total for search results
                    Stepper(value: $baseStatTotal, in: range, step: step){
                        Text("BST Min: \(baseStatTotal)")
                    }
                }
                HStack {
                    Button("Cancel"){
                        
                    }
                    .foregroundStyle(.red)
                    Button("Search"){
                        
                    }
                    .buttonStyle(.borderedProminent)
                    .frame(maxWidth: .infinity, alignment: .trailing)
                }
            }
            .navigationTitle("Search")
        }
        
    }
}

#Preview {
    FormView()
}
