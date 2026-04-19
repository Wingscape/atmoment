//
//  ContentView.swift
//  atmoment
//
//  Created by Naufal Fatihul Ihsan on 31/03/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        let images = [
            "Picture1", "Picture2", "Picture3",
            "Picture4", "Picture5", "Picture6",
            "Picture7", "Picture8"
        ]
        
        GeometryReader { geometry in
            let columnCount = max(1, Int(geometry.size.width / 416))
            
            ScrollView {
                HStack(alignment: .top, spacing: 24) {
                    ForEach(0..<columnCount, id: \.self) { columnIndex in
                        VStack(spacing: 24) {
                            ForEach(
                                images.indices.filter { $0 % columnCount == columnIndex },
                                id: \.self
                            ) { index in
                                Image(images[index])
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .cornerRadius(16)
                                    .overlay(alignment: .bottomLeading) {
                                        Text("Lorem Ipsum")
                                            .bold(true)
                                            .foregroundColor(.white)
                                            .padding(.all, 20)
                                    }
                            }
                        }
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
}

#Preview {
    ContentView()
}
