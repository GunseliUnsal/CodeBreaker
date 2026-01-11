//
//  MatchMarkers.swift
//  CodeBreaker
//
//  Created by Günseli Ünsal on 10.01.2026.
//

import SwiftUI

enum Match {
    case nomatch
    case inexact
    case exact
}

struct MatchMarkers: View {
    var matches: [Match]
    
    var body: some View {
        VStack{
            HStack{
                matchMarker(peg: 0)
                matchMarker(peg: 1)
        }
            
            HStack{
                matchMarker(peg: 2)
                matchMarker(peg: 3)
            }
        }
    }
    
    func matchMarker(peg: Int) -> some View {
        let exactCount: Int = matches.count(where: { match in match == .exact})
        let foundCount: Int = matches.count(where: { match in match != .nomatch})
        return Circle()
            .fill(exactCount > peg ? Color.primary : Color.clear)
            .strokeBorder(foundCount > peg ? Color.primary : Color.clear, lineWidth: 2).aspectRatio(1, contentMode: .fit)
    }
}

#Preview {
    MatchMarkers(matches: [.inexact, .exact, .nomatch, .exact])
}

