//
//  EditPetView.swift
//  Paws
//
//  Created by Mritunjay Agarwal on 09/03/26.
//

import SwiftUI
import SwiftData
import PhotosUI

struct EditPetView: View {
    @Environment(\.dismiss) private var dismiss
    @Bindable var pet: Pet
    @State private var photoPickerItem: PhotosPickerItem?
    var body: some View {
        Form{
            if let imageData = pet.image {
                if let image = UIImage(data: imageData) {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFit()
                        .clipShape(RoundedRectangle(cornerRadius: 8, style: .circular))
                        .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: 300)
                        .padding(.top)
                }
            }else {
                CustomContentUnavailableView(icon: "pawprint.circle", title: " Add a photo", description: "add a photo to glazem")
                    .padding(.top)
            }
            
            PhotosPicker(selection: $photoPickerItem, matching: .images){
                Label("Select a photo", systemImage: "photo.badge.plus")
                    .frame(minWidth: 0, maxWidth: .infinity)
            }
            
            
            TextField("Name", text: $pet.name)
                .textFieldStyle(.roundedBorder)
                .font(.largeTitle.weight(.light))
                .padding(.vertical)
            
            Button {
                dismiss()
            }label: {
                Text("Save")
                    .font(.title3.weight(.medium))
                    .padding(10)
                    .frame(minWidth: 0, maxWidth: .infinity)
            }
            .buttonStyle(.glassProminent)
            .listRowSeparator(.hidden)
            .padding(.bottom)
        }
        .listStyle(.plain)
        .navigationBarTitle("Edit \(pet.name)")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden()
        .onChange(of: photoPickerItem){
            Task {
                pet.image = try? await photoPickerItem?.loadTransferable(type: Data.self)
            }
        }
    }
}

#Preview {
    NavigationStack {
        let configuration = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try? ModelContainer(for: Pet.self, configurations: configuration)
        let sampleData = Pet(name: "Dixy")

        if let container {
            EditPetView(pet: sampleData)
                .modelContainer(container)
        } else {
            EmptyView()
        }
    }
}
