//
//  HeaderView.swift
//  PokeProTeamBuilder
//
//  Created by Dylan Follis on 4/10/26.
//

import SwiftUI

//Header component
struct HeaderView: View {
    let text: String
    var body: some View{
        HStack {
            Text(text)
                .bold()
                .font(.system(.title))
        }
    }
    
}

#Preview {
    HeaderView(text: sampleData.Pokemon[0].name)
}
