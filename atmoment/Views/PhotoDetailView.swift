//
//  PhotoDetailView.swift
//  atmoment
//
//  Created by Naufal Fatihul Ihsan on 08/05/26.
//

import SwiftUI

struct PhotoDetailView: View {
    let url: URL
    @State private var image: NSImage? = nil
    @Environment(\.dismiss) private var dismiss
    
    func deleteImage() {
        try? FileManager.default.removeItem(at: url)
        dismiss()
    }
    
    var body: some View {
        GeometryReader { geometry in
            VStack(alignment: .leading, spacing: 48) {
                if let image {
                    Image(nsImage: image)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(maxHeight: geometry.size.height * 0.7)
                } else {
                    Rectangle()
                        .fill(.quaternary)
                        .frame(maxHeight: geometry.size.height * 0.7)
                }
                
                VStack(spacing: 14) {
                    Text("Notes")
                        .font(.system(size: 32, weight: .bold))
                    
                    Text("Lorem Ipsum")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            .padding(.horizontal, 72)
            .navigationBarBackButtonHidden(false)
            .toolbar {
                ToolbarItemGroup(placement: .primaryAction) {
                    Button("Delete", systemImage: "trash") {
                        deleteImage()
                    }
                    
                    Button("Add", systemImage: "plus") {
//                        pickImages()
                    }
                }
                
                ToolbarItem(placement: .primaryAction) {
                    Button("Edit") {}
                }
            }
            .onAppear {
                image = NSImage(contentsOf: url)
            }
            
        }
    }
}
