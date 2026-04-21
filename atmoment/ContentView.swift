//
//  ContentView.swift
//  atmoment
//
//  Created by Naufal Fatihul Ihsan on 31/03/26.
//

import SwiftUI

struct ImageItem: Identifiable {
    let id = UUID()
    let name: String
    let thumbnail: String
    let description: String
}

struct ContentView: View {
    var body: some View {
        let images: [ImageItem] = [
            ImageItem(name: "Picture1", thumbnail: "Lorem Ipsum", description: ""),
            ImageItem(name: "Picture2", thumbnail: "Lorem Ipsum", description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nunc interdum, odio a faucibus blandit, ligula nisi facilisis neque, volutpat porttitor leo urna a turpis. Fusce ligula elit, euismod a malesuada eu, congue convallis sem. Pellentesque cursus eros eget ante luctus, nec vulputa…"),
            ImageItem(name: "Picture3", thumbnail: "Lorem Ipsum", description: "Cras ut egestas ligula. Quisque ut enim tortor. Duis enim magna, sodales et orci eget, mollis elementum mauris."),
            ImageItem(name: "Picture4", thumbnail: "Lorem Ipsum", description: ""),
            ImageItem(name: "Picture5", thumbnail: "Lorem Ipsum", description: "Lorem ipsum dolor sit amet, consectetur adipiscing…"),
            ImageItem(name: "Picture6", thumbnail: "Lorem Ipsum", description: ""),
            ImageItem(name: "Picture7", thumbnail: "Lorem Ipsum", description: ""),
            ImageItem(name: "Picture8", thumbnail: "Lorem Ipsum", description: ""),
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
                                Image(images[index].name)
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .cornerRadius(16)
                                    .overlay() {
                                        GeometryReader { geometry in
                                            ZStack(alignment: .bottomLeading) {
                                                LinearGradient(
                                                    colors: [.black.opacity(0.7), .clear],
                                                    startPoint: .bottom,
                                                    endPoint: .top
                                                )
                                                .frame(height: geometry.size.height * 0.25)
                                                
                                                VStack(spacing: 8) {
                                                    Spacer()
                                                    Text(images[index].thumbnail)
                                                        .font(.system(size: 26, weight: .bold))
                                                        .foregroundColor(.white)
                                                        .frame(maxWidth: .infinity, alignment: .leading)
                                                    
                                                    if !images[index].description.isEmpty {
                                                        Text(images[index].description)
                                                            .font(.system(size: 13, weight: .semibold))
                                                            .foregroundColor(.white)
                                                            .frame(maxWidth: .infinity, alignment: .leading)
                                                    }
                                                }
                                                .padding(.all, 24)
                                            }
                                            
                                        }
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
