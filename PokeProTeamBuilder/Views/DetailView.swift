//
//  DetailView.swift
//  PokeProTeamBuilder
//
//  Created by Dylan Follis on 4/9/26.
//

import SwiftUI

struct DetailView: View {
    let member: TeamMember
    let deleteMember: (() -> Void)?
    @State private var isShowingAlert: Bool = false

    var body: some View {
        ScrollView {
            // Displays name and pokemon image
            VStack {
                HeaderView(text: member.pokemon.name)
                // Displays held item over pokemon
                ZStack {
                    Image("\(member.pokemon.dexID)")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 200, height: 200)
                        .imageModifier()

                    // checks for a held item
                    if let item = member.heldItem {
                        Image(item.filename)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 50, height: 50)
                            .offset(x: 25, y: 25)

                    }
                }
                // Summary box
                GroupBox(
                    content: {
                        VStack {
                            HStack {
                                // Type info
                                HStack {
                                    Text("\(member.pokemon.type1)".titlized)
                                    // checks if the pokemon has a second type
                                    if let t2 = member.pokemon.type2 {
                                        Text("\(t2)".titlized)
                                    }
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.leading)

                                // Ability info
                                HStack {
                                    Text(member.ability.name)
                                }
                                .frame(maxWidth: .infinity, alignment: .trailing)
                                .padding(.trailing)
                            }
                        }
                    },
                    label: {
                        Label("Summary", systemImage: "list.bullet")
                    })

                // Moves box
                GroupBox(
                    content: {
                        VStack {
                            // Move info
                            HStack {
                                Text(member.move1.name)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding(.leading)
                                // unwraps moves if they exist
                                if let move2 = member.move2?.name {
                                    Text(move2)
                                        .frame(maxWidth: .infinity, alignment: .trailing)
                                        .padding(.trailing)
                                }
                            }
                            HStack {
                                if let move3 = member.move3?.name {
                                    Text(move3)
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                        .padding(.leading)
                                }
                                if let move4 = member.move4?.name {
                                    Text(move4)
                                        .frame(maxWidth: .infinity, alignment: .trailing)
                                        .padding(.trailing)
                                }
                            }
                        }
                    },
                    label: {
                        Label("Moves", systemImage: "list.bullet")
                    })
                // Delete buttons with Alert message
                if let dm = deleteMember {
                    Button("Delete", role: .destructive) {
                        isShowingAlert = true
                    }
                    .alert("Warning", isPresented: $isShowingAlert) {
                        Button("Yes", role: .destructive) {
                            dm()
                            isShowingAlert = false
                        }
                        Button("No", role: .cancel) {
                            isShowingAlert = false
                        }
                    } message: {
                        Text("Are you sure you want to remove this Pokemon?")
                    }
                }
            }

        }
    }
}

#Preview {
    DetailView(member: sampleData.Team.members[0], deleteMember: {})
}
