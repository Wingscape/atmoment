//
//  ContentView.swift
//  atmoment
//
//  Created by Naufal Fatihul Ihsan on 31/03/26.
//

import UniformTypeIdentifiers
import SwiftUI
import AppKit

//struct ImageItem: Identifiable {
//    let id = UUID()
//    let name: String
//    let thumbnail: String
//    let description: String
//}
//
//struct ImageCard: View {
//    @State private var isHovering = false
//    let item: ImageItem
//    
//    var body: some View {
//        Image(item.name)
//            .resizable()
//            .aspectRatio(contentMode: .fit)
//            .cornerRadius(16)
//            .overlay() {
//                GeometryReader { geometry in
//                    ZStack(alignment: .bottomLeading) {
//                        Rectangle()
//                            .fill(.ultraThickMaterial)
//                            .frame(height: geometry.size.height * (isHovering ? 0.3 : 0.2))
//                            .mask {
//                                LinearGradient(
//                                    colors: [.white, .clear],
//                                    startPoint: .bottom,
//                                    endPoint: .top
//                                )
//                            }
//                            .cornerRadius(16)
//                        
//                        VStack(spacing: 8) {
//                            Spacer()
//                            Text(item.thumbnail)
//                                .font(.system(size: 26, weight: .bold))
//                                .foregroundColor(.white)
//                                .frame(maxWidth: .infinity, alignment: .leading)
//                            
//                            if isHovering && !item.description.isEmpty {
//                                Text(String(item.description.prefix(120)) + "...")
//                                    .font(.system(size: 13, weight: .semibold))
//                                    .foregroundColor(.white)
//                                    .frame(maxWidth: .infinity, alignment: .leading)
//                            }
//                        }
//                        .padding(.all, 24)
//                    }
//                }
//            }
//            .animation(.easeInOut(duration: 0.2), value: isHovering)
//            .onHover { hovering in
//                isHovering = hovering
//            }
//    }
//}

struct ImageCard: View {
    let url: URL
    var isSelected: Bool = false
    
    @State private var isHovering = false
    @State private var image: NSImage? = nil
    
    var body: some View {
        Group {
            if let image {
                Image(nsImage: image)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .cornerRadius(16)
                    .overlay {
                        GeometryReader { geometry in
                            ZStack(alignment: .bottomLeading) {
                                Rectangle()
                                    .fill(.ultraThickMaterial)
                                    .frame(height: geometry.size.height * (isHovering ? 0.3 : 0.2))
                                    .mask {
                                        LinearGradient(
                                            colors: [.white, .clear],
                                            startPoint: .bottom,
                                            endPoint: .top
                                        )
                                    }
                                    .cornerRadius(16)
                                
                                Text(url.deletingPathExtension().lastPathComponent)
                                    .font(.system(size: 26, weight: .bold))
                                    .foregroundStyle(.white)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding(.all, 24)
                            }
                        }
                    }
                    .overlay {
                        RoundedRectangle(cornerRadius: 16)
                            .strokeBorder(.blue, lineWidth: isSelected ? 4 : 0)
                    }
                    .animation(.easeInOut(duration: 0.2), value: isHovering)
                    .animation(.easeInOut(duration: 0.15), value: isSelected)
                    .onHover { hovering in
                        isHovering = hovering
                    }
            } else {
                RoundedRectangle(cornerRadius: 16)
                    .fill(.quaternary)
                    .aspectRatio(1, contentMode: .fit)
            }
        }
        .onAppear {
            image = NSImage(contentsOf: url)
        }
    }
}

struct EmptyStateView: View {
    let onAdd: () -> Void
    
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "photo.on.rectangle.angled")
                .font(.system(size: 64))
                .foregroundStyle(.quaternary)
            
            Text("No Memories Yet")
                .font(.title2)
                .fontWeight(.semibold)
            
            Text("Add your first images to get started")
                .font(.body)
                .foregroundStyle(.secondary)
            
            Button("Add Images") {
                onAdd()
            }
            .buttonStyle(.borderedProminent)
            .padding(.top, 8)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

struct ContentView: View {
    @State private var images: [URL] = []
    @State private var selectedURL: URL? = nil
    @State private var selectedURLs: Set<URL> = []
    @State private var path = NavigationPath()
    
    @State private var memories: [MemoryImage] = []
    @State private var selectedIDs: Set<String> = []
    
    func memoriesFolder() -> URL {
        FileManager.default
            .urls(for : .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("memories")
    }
    
    func saveToMemoriesFolder(from sourceURL: URL) {
        let fileManager = FileManager.default
        let memoriesURL = memoriesFolder()
        
        if !fileManager.fileExists(atPath: memoriesURL.path) {
            do {
                try fileManager.createDirectory(at: memoriesURL, withIntermediateDirectories: true)
            } catch let error {
                print(error.localizedDescription)
            }
        }
        
        var destinationURL = memoriesURL.appendingPathComponent(sourceURL.lastPathComponent)
        
        if fileManager.fileExists(atPath: destinationURL.path) {
            let name = sourceURL.deletingPathExtension().lastPathComponent
            let ext = sourceURL.pathExtension
            destinationURL = memoriesURL.appendingPathComponent("\(name)_\(UUID().uuidString).\(ext)")
        }
        
        do {
            try fileManager.copyItem(at: sourceURL, to: destinationURL)
            
            let memory = MemoryImage(
                title: sourceURL.deletingPathExtension().lastPathComponent,
                originalPath: destinationURL.path
            )
            
            try DatabaseManager.shared.insert(memory)
            memories.insert(memory, at: 0)
        } catch {
            print("Failed to save: \(error)")
        }
    }
    
    func pickImages() {
        let panel = NSOpenPanel()
        panel.allowsMultipleSelection = true
        panel.canChooseDirectories = false
        panel.canChooseFiles = true
        panel.allowedContentTypes = [.jpeg, .png, .tiff]
        
        guard panel.runModal() == .OK else {return}
        
        for url in panel.urls {
            saveToMemoriesFolder(from: url)
        }
    }
    
    func loadImagesFromDisk() {
        memories = (try? DatabaseManager.shared.fetchAll()) ?? []
    }
    
    func deleteSelected() {
        // TODO: it deletes the wrong images
        let toDelete = memories.filter { selectedURLs.contains(URL(fileURLWithPath: $0.originalPath)) }
        
        for memory in toDelete {
            try? FileManager.default.removeItem(atPath: memory.originalPath)
            try? DatabaseManager.shared.delete(id: memory.id)
        }
        
        memories.removeAll { toDelete.map(\.id).contains($0.id) }
        selectedURLs.removeAll()
    }
    
    var body: some View {
//        let images: [ImageItem] = [
//            ImageItem(name: "Picture1", thumbnail: "Lorem Ipsum", description: ""),
//            ImageItem(name: "Picture2", thumbnail: "Lorem Ipsum", description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nunc interdum, odio a faucibus blandit, ligula nisi facilisis neque, volutpat porttitor leo urna a turpis. Fusce ligula elit, euismod a malesuada eu, congue convallis sem. Pellentesque cursus eros eget ante luctus, nec vulput"),
//            ImageItem(name: "Picture3", thumbnail: "Lorem Ipsum", description: "Cras ut egestas ligula. Quisque ut enim tortor. Duis enim magna, sodales et orci eget, mollis elementum mauris."),
//            ImageItem(name: "Picture4", thumbnail: "Lorem Ipsum", description: ""),
//            ImageItem(name: "Picture5", thumbnail: "Lorem Ipsum", description: "Lorem ipsum dolor sit amet, consectetur adipiscing vivamus quis orci sagittis, dictum neque scelerisque, interdum tellus."),
//            ImageItem(name: "Picture6", thumbnail: "Lorem Ipsum", description: ""),
//            ImageItem(name: "Picture7", thumbnail: "Lorem Ipsum", description: ""),
//            ImageItem(name: "Picture8", thumbnail: "Lorem Ipsum", description: ""),
//        ]
        NavigationStack(path: $path) {
            GeometryReader { geometry in
                if memories.isEmpty {
                    EmptyStateView {
                        pickImages()
                    }
                } else {
                    let columnCount = max(1, Int(geometry.size.width / 416))
                    
                    ScrollView {
                        HStack(alignment: .top, spacing: 24) {
                            ForEach(0..<columnCount, id: \.self) { columnIndex in
                                VStack(spacing: 24) {
                                    ForEach(
                                        memories.indices.filter { $0 % columnCount == columnIndex },
                                        id: \.self
                                    ) { index in
                                        ImageCard(
                                            url: URL(fileURLWithPath: memories[index].originalPath),
                                            isSelected: selectedIDs.contains(memories[index].id)
                                        )
                                        .simultaneousGesture(
                                            TapGesture(count: 2).onEnded {
                                                path.append(URL(fileURLWithPath: memories[index].originalPath))
                                            }
                                        )
                                        .simultaneousGesture(
                                            TapGesture(count: 1).onEnded {
                                                if selectedIDs.contains(memories[index].id) {
                                                    selectedIDs.remove(memories[index].id)
                                                } else {
                                                    selectedIDs.insert(memories[index].id)
                                                }
                                            }
                                        )
                                    }
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Your Memories")
            .navigationDestination(for: URL.self) { url in
                // TODO: it doesnt refresh when the images deleted
                PhotoDetailView(url: url)
            }
            .contentMargins(.horizontal, 72, for: .scrollContent)
            .contentMargins(.top, 20, for: .scrollContent)
            .toolbar {
                ToolbarItemGroup(placement: .primaryAction) {
                    Button("Delete", systemImage: "trash") {
                        deleteSelected()
                    }.disabled(selectedIDs.isEmpty)
                    
                    Button("Add", systemImage: "plus") {
                        pickImages()
                    }
                }
                
                ToolbarItem(placement: .primaryAction) {
                    Button("Edit") {}.disabled(true)
                }
                
                ToolbarItem(placement: .primaryAction) {
                    Button("Apply", systemImage: "checkmark") {}
                        .disabled(selectedIDs.isEmpty)
                }
            }
            .onAppear {
                // TODO: everytime data is added through image picker, this code will also load the image,
                // result unnecessary steps cause the data is already appended in the list of image
                loadImagesFromDisk()
            }
            .dropDestination(for: URL.self) { droppedURLs, _ in
                for url in droppedURLs {
                    saveToMemoriesFolder(from: url)
                }
                return true
            }
        }
    }
}

#Preview {
    ContentView()
}
