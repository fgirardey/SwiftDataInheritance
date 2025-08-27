//
//  LinkItemFormView.swift
//  SwiftDataInheritance
//
//  Created by Florian Girardey on 27/08/2025.
//

import SwiftData
import SwiftUI

struct LinkItemFormView: View {
	@Environment(\.dismiss) private var dismiss
	@Environment(\.modelContext) private var modelContext

	@State private var name = ""
	@State private var href = ""
	@State private var url: URL? = nil
	@State private var collection: CollectionItem?

	var body: some View {
		NavigationStack {
			Form {
				TextField("Name", text: $name)
				TextField("URL", text: $href)
					.textContentType(.URL)
					.keyboardType(.URL)
					.autocapitalization(.none)
				CollectionPickerView(selection: $collection)
			}
			.navigationTitle("New link")
			.toolbarTitleDisplayMode(.inline)
			.toolbar {
				ToolbarItem(placement: .cancellationAction) {
					Button(action: { dismiss() }) {
						Label("Cancel", systemImage: "xmark")
					}
				}

				ToolbarItem(placement: .confirmationAction) {
					Button(action: saveLink) {
						Label("Save", systemImage: "checkmark")
					}
					.disabled(name.isEmpty)
				}
			}
		}
		.presentationDetents([.medium, .large])
	}

	private func saveLink() {
		guard let url = URL(string: href) else { return }
		let newLink = LinkItem(
			name: name,
			url: url,
			parent: collection
		)
		modelContext.insert(newLink)

		try? modelContext.save()

		dismiss()
	}
}

#Preview {
	Spacer().sheet(isPresented: .constant(true)) {
		LinkItemFormView()
	}
}
