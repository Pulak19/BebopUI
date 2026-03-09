//
//  ComponentModel.swift
//  BebopUI
//
//  Created by Pulak Anand on 09/03/26.
//

import Foundation

struct ComponentItem: Identifiable {
    let id = UUID()
    let name: String
    let category: String
}

struct ComponentData {
    static let coreComponents: [ComponentItem] = [
        ComponentItem(name: "App Bar", category: "Core"),
        ComponentItem(name: "Avatar", category: "Core"),
        ComponentItem(name: "Badge", category: "Core"),
        ComponentItem(name: "Bottom Sheet", category: "Core"),
        ComponentItem(name: "Buttons", category: "Core"),
        ComponentItem(name: "Cards", category: "Core"),
        ComponentItem(name: "Call out", category: "Core"),
        ComponentItem(name: "CCB - Contextual Command Bar", category: "Core"),
        ComponentItem(name: "Chip", category: "Core"),
        ComponentItem(name: "Controls", category: "Core"),
        ComponentItem(name: "Dialog", category: "Core"),
    ]

    static let otherComponents: [ComponentItem] = [
        ComponentItem(name: "Progress", category: "Others"),
        ComponentItem(name: "Tooltip", category: "Others"),
    ]
}
