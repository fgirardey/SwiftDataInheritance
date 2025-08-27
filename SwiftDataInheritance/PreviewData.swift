//
//  PreviewData.swift
//  SwiftDataInheritance
//
//  Created by Florian Girardey on 27/08/2025.
//

import Foundation
import SwiftData

@MainActor
class PreviewData {
	static let shared = PreviewData()

	let modelContainer: ModelContainer

	var context: ModelContext {
		modelContainer.mainContext
	}

	private init() {
		modelContainer = ConfigureModelContainer(preview: true)
		insertSampleData()
	}

	private func insertSampleData() {

		let workCollection = CollectionItem(name: "Work", icon: "briefcase")
		let techCollection = CollectionItem(name: "Tech", icon: "keyboard", parent: workCollection)
		let swiftCollection = CollectionItem(name: "Swift", icon: "swift", parent: techCollection)
		context.insert(workCollection)
		context.insert(techCollection)
		context.insert(swiftCollection)

		let swiftLink = LinkItem(name: "Swift", url: URL(string: "https://www.swift.org/")!, parent: swiftCollection)
		context.insert(swiftLink)

		try? context.save()
	}
}
