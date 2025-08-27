//
//  CollectionItemFormView.swift
//  SwiftDataInheritance
//
//  Created by Florian Girardey on 27/08/2025.
//

import SwiftData
import SwiftUI

struct CollectionPickerView: View {
	let title = "Select Collection"

	@Binding var selection: CollectionItem?

	@Environment(\.dismiss) private var dismiss
	@Environment(\.modelContext) private var modelContext
	
	@Query(
		filter: #Predicate<CollectionItem> {
			$0.parent == nil
		},
		sort: \.name
	)
	private var collections: [CollectionItem]

	var body: some View {
		NavigationLink {
			List(collections, id: \.self, children: \.childrenCollection, selection: $selection) { collection in
				Label(collection.name, systemImage: collection.icon ?? "folder")
			}
		} label: {
			HStack {
				Text(title)
				Spacer()
				if let selection = selection {
					Text(selection.name)
						.foregroundStyle(.secondary)
				}
			}
		}
	}
}

#Preview {
	@Previewable @State var selection: CollectionItem? = nil

	Spacer()
		.sheet(isPresented: .constant(true)) {
			NavigationStack {
				Form {
					CollectionPickerView(selection: $selection)
				}
			}
		}
		.modelContainer(PreviewData.shared.modelContainer)
}
