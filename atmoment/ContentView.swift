//
//  ContentView.swift
//  atmoment
//
//  Created by Naufal Fatihul Ihsan on 31/03/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ScrollView {
            LazyVGrid(columns: [.init(.adaptive(minimum: 416), alignment: .top)], spacing: 24) {
                Image("Picture1").resizable().aspectRatio(contentMode: .fit).cornerRadius(16)
                Image("Picture2").resizable().aspectRatio(contentMode: .fit).cornerRadius(16)
                Image("Picture3").resizable().aspectRatio(contentMode: .fit).cornerRadius(16)
                Image("Picture4").resizable().aspectRatio(contentMode: .fit).cornerRadius(16)
                Image("Picture5").resizable().aspectRatio(contentMode: .fit).cornerRadius(16)
                Image("Picture6").resizable().aspectRatio(contentMode: .fit).cornerRadius(16)
                Image("Picture7").resizable().aspectRatio(contentMode: .fit).cornerRadius(16)
                Image("Picture8").resizable().aspectRatio(contentMode: .fit).cornerRadius(16)
            }
        }
        .padding([.leading, .trailing], 72)
        .contentMargins(.top, 20, for: .scrollContent)
    }
}

#Preview {
    ContentView()
}
