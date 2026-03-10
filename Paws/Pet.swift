//
//  Pet.swift
//  Paws
//
//  Created by Mritunjay Agarwal on 09/03/26.
//

import Foundation
import SwiftData


@Model
final class Pet {
    var name: String
    @Attribute(.externalStorage) var image: Data?
    
    init(name: String, image: Data? = nil) {
        self.name = name
        self.image = image
    }
}

extension Pet {
    @MainActor
    static var preview: ModelContainer {
        let configuration = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try! ModelContainer(for: Pet.self, configurations: configuration)
        
        container.mainContext.insert(Pet(name: "Rexy"))
        container.mainContext.insert(Pet(name: "Jeky"))
        container.mainContext.insert(Pet(name: "Maxy"))
        container.mainContext.insert(Pet(name: "Marcp"))
        
        
        return container
        
    }
}
