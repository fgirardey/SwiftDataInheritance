//
//  ContentView.swift
//  SwiftDataInheritance
//
//  Created by Florian Girardey on 27/08/2025.
//

import SwiftData
import SwiftUI

struct ItemListView: View {
	@Binding var activeSheet: ActiveSheet?
	let collection: CollectionItem?

	@Environment(\.modelContext) private var modelContext
	@Query private var items: [Item]

	init(activeSheet: Binding<ActiveSheet?>, collection: CollectionItem?) {
		_activeSheet = activeSheet
		self.collection = collection

		let collectionId = collection?.id

		_items = Query(
			filter: collectionId == nil
				? #Predicate<Item> { $0.parent == nil }
				: #Predicate<Item> { $0.parent?.id == collectionId },
			sort: \.name
		)
	}

	var body: some View {
		List(items, children: \.childrenOrNil) { item in
			if let collection = item as? CollectionItem {
				NavigationLink(value: collection) {
					Label(collection.name, systemImage: collection.icon ?? "folder")
				}
				.contextMenu {
					Button(role: .destructive) {
						deleteItem(item: item)
					} label: {
						Label("Delete", systemImage: "trash")
					}
				}
				.swipeActions(edge: .trailing, allowsFullSwipe: true) {
					Button(role: .destructive) {
						deleteItem(item: item)
					} label: {
						Label("Delete", systemImage: "trash")
					}
				}
			}
			if let link = item as? LinkItem {
				Link(destination: link.url) {
					Label(link.name, systemImage: "link")
				}
				.tint(.primary)
				.contextMenu {
					Button(role: .destructive) {
						deleteItem(item: item)
					} label: {
						Label("Delete", systemImage: "trash")
					}
				}
			}
		}
	}

	private func deleteItem(item: Item) {
		withAnimation {
			modelContext.delete(item)
		}
	}
}

#Preview {
	ContentView()
		.modelContainer(PreviewData.shared.modelContainer)
}
