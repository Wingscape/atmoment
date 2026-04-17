//
//  ContentView.swift
//  atmoment
//
//  Created by Naufal Fatihul Ihsan on 31/03/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
//        let images = Array (
//            repeating: {
//                VStack {
//                    Image("Picture1").resizable().aspectRatio(contentMode: .fit).cornerRadius(16)
//                    Image("Picture2").resizable().aspectRatio(contentMode: .fit).cornerRadius(16)
//                    Image("Picture3").resizable().aspectRatio(contentMode: .fit).cornerRadius(16)
//                }
//            },
//            count: 3
//        )
        
        ScrollView {
            LazyVGrid(columns: [.init(.adaptive(minimum: 416), spacing: 24, alignment: .top)], spacing: 24) {
                VStack {
                    Image("Picture1").resizable().aspectRatio(contentMode: .fit).cornerRadius(16)
                    Image("Picture2").resizable().aspectRatio(contentMode: .fit).cornerRadius(16)
                    Image("Picture3").resizable().aspectRatio(contentMode: .fit).cornerRadius(16)
                }
                
                VStack {
                    Image("Picture4").resizable().aspectRatio(contentMode: .fit).cornerRadius(16)
                    Image("Picture5").resizable().aspectRatio(contentMode: .fit).cornerRadius(16)
                    Image("Picture6").resizable().aspectRatio(contentMode: .fit).cornerRadius(16)
                }
                
                VStack {
                    Image("Picture7").resizable().aspectRatio(contentMode: .fit).cornerRadius(16)
                    Image("Picture8").resizable().aspectRatio(contentMode: .fit).cornerRadius(16)
                }
            }
        }
        .navigationTitle("Your Memories")
        .contentMargins(.horizontal, 72, for: .scrollContent)
        .contentMargins(.top, 20, for: .scrollContent)
        .toolbar {
            ToolbarItemGroup(placement: .primaryAction) {
                Button("Delete", systemImage: "trash") {}
                Button("Add", systemImage: "plus") {}
            }
            
            ToolbarItem(placement: .primaryAction) {
                Button("Edit") {}
            }
            
            ToolbarItem(placement: .primaryAction) {
                Button("Apply", systemImage: "checkmark") {}
            }
        }
    }
}

#Preview {
    ContentView()
}
