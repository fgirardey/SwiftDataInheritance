//
//  CollectionItemFormView.swift
//  SwiftDataInheritance
//
//  Created by Florian Girardey on 27/08/2025.
//

import SwiftData
import SwiftUI

struct CollectionItemFormView: View {
	@Environment(\.dismiss) private var dismiss
	@Environment(\.modelContext) private var modelContext

	@State private var name = ""
	@State private var icon: String = ""
	@State private var collection: CollectionItem?

	var body: some View {
		NavigationStack {
			Form {
				Section {
					HStack {
						TextField("Title", text: $name)
						TextField("🧠", text: $icon)
							.fixedSize()
							.frame(width: 20)
							.padding(8)
							.background(
								RoundedRectangle(cornerRadius: 8)
									.fill(Color(UIColor.systemGroupedBackground))
							)
					}
					
					CollectionPickerView(selection: $collection)
				}
				
			}
			.navigationTitle("New collection")
			.toolbarTitleDisplayMode(.inline)
			.toolbar {
				ToolbarItem(placement: .cancellationAction) {
					Button(action: { dismiss() }) {
						Label("Cancel", systemImage: "xmark")
					}
				}

				ToolbarItem(placement: .confirmationAction) {
					Button(action: saveCollection) {
						Label("Save", systemImage: "checkmark")
					}
					.disabled(name.isEmpty)
				}
			}
		}
		.presentationDetents([.medium, .large])
	}

	private func saveCollection() {
		let newCollection = CollectionItem(
			name: name,
			icon: icon,
			parent: collection
		)
		modelContext.insert(newCollection)

		try? modelContext.save()

		dismiss()
	}
}

#Preview {
	Spacer().sheet(isPresented: .constant(true)) {
		CollectionItemFormView()
	}
}
