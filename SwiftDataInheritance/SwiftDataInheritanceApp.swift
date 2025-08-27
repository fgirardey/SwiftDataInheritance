//
//  SwiftDataInheritanceApp.swift
//  SwiftDataInheritance
//
//  Created by Florian Girardey on 27/08/2025.
//

import SwiftData
import SwiftUI

@main
struct SwiftDataInheritanceApp: App {
	var body: some Scene {
		let sharedModelContainer = ConfigureModelContainer()

		WindowGroup {
			ContentView()
		}
		.modelContainer(sharedModelContainer)
	}
}
