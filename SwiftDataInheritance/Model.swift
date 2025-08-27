//
//  Item.swift
//  SwiftDataInheritance
//
//  Created by Florian Girardey on 27/08/2025.
//

import Foundation
import SwiftData

@Model
class Item {
	var name: String
	var timestamp: Date

	@Relationship
	var parent: Item?

	@Relationship(deleteRule: .cascade, inverse: \Item.parent)
	var children: [Item] = []

	init(
		name: String,
		parent: Item? = nil,
		timestamp: Date = .now,
	) {
		self.name = name
		self.parent = parent
		self.timestamp = timestamp
	}
	
	var childrenOrNil: [Item]? {
		children.isEmpty ? nil : children
	}
}

@available(iOS 26.0, *)
@Model final class CollectionItem: Item {
	var icon: String?

	init(
		name: String,
		icon: String? = nil,
		parent: Item? = nil,
		timestamp: Date = .now,
	) {
		self.icon = icon
		super.init(name: name, parent: parent, timestamp: timestamp)
	}
	
	var childrenCollection: [CollectionItem]? {
		let collections = children.compactMap { $0 as? CollectionItem }
		return collections.isEmpty ? nil : collections
	}
}

@available(iOS 26.0, *)
@Model final class LinkItem: Item {
	var url: URL

	init(
		name: String,
		url: URL,
		parent: Item? = nil,
		timestamp: Date = .now,
	) {
		self.url = url
		super.init(name: name, parent: parent, timestamp: timestamp)
	}
}
