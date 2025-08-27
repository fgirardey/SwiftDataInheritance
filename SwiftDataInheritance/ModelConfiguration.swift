//
//  ModelConfiguration.swift
//  SwiftDataInheritance
//
//  Created by Florian Girardey on 27/08/2025.
//

import SwiftData

public func ConfigureModelContainer(preview: Bool = false) -> ModelContainer {
	let schema = Schema([
		CollectionItem.self,
		LinkItem.self,
	])
	let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: preview)

	do {
		return try ModelContainer(for: schema, configurations: [modelConfiguration])
	} catch {
		fatalError("Could not create ModelContainer: \(error)")
	}
}
