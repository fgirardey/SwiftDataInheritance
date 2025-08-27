//
//  ContentView.swift
//  SwiftDataInheritance
//
//  Created by Florian Girardey on 27/08/2025.
//

import SwiftData
import SwiftUI

enum ActiveSheet: Identifiable {
	case addCollection
	case addLink

	var id: Int {
		hashValue
	}
}

struct ContentView: View {
	@State private var activeSheet: ActiveSheet?

	var body: some View {
		NavigationStack {
			ItemListView(activeSheet: $activeSheet, collection: nil)
				.navigationDestination(for: CollectionItem.self) { collection in
					ItemListView(activeSheet: $activeSheet, collection: collection)
						.navigationTitle(collection.name)
				}
				.toolbar {
					ToolbarItem(placement: .primaryAction) {
						EditButton()
					}
					ToolbarItem {
						Menu {
							Button(action: openAddLinkSheet) {
								Label("Link", systemImage: "link.badge.plus")
							}
							Button(action: openAddCollectionSheet) {
								Label("Collection", systemImage: "folder.badge.plus")
							}
						} label: {
							Label("Add", systemImage: "plus")
						}
					}
				}
				.sheet(item: $activeSheet) {
					switch $0 {
					case .addCollection:
						CollectionItemFormView()
					case .addLink:
						LinkItemFormView()
					}
				}
		}
	}

	private func openAddCollectionSheet() {
		withAnimation {
			activeSheet = .addCollection
		}
	}

	private func openAddLinkSheet() {
		withAnimation {
			activeSheet = .addLink
		}
	}
}

#Preview {
	ContentView()
		.modelContainer(PreviewData.shared.modelContainer)
}
