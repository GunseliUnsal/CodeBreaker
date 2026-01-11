//
//  ContentView.swift
//  CodeBreaker
//
//  Created by Günseli Ünsal on 7.01.2026.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack{
            pegs(colors: [.blue,.green,.red,.yellow])
            pegs(colors: [.green,.red,.green,.red])
            pegs(colors: [.yellow,.blue,.red,.yellow])
            pegs(colors: [.red,.green,.blue,.yellow])
        }
        .padding(10)
    }
    
    func pegs(colors: Array<Color>) -> some View {
        HStack{
            ForEach(colors.indices, id: \.self) { index in
                RoundedRectangle(cornerRadius: 10)
                    .aspectRatio(1, contentMode: .fit)
                    .foregroundStyle(colors[index])
            }
            
            MatchMarkers(matches: [.exact, .inexact, .nomatch, .exact])
            
        }
    }
    
}



#Preview {
    ContentView()
}
