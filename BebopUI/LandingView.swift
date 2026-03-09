//
//  LandingView.swift
//  BebopUI
//
//  Created by Pulak Anand on 09/03/26.
//

import SwiftUI

struct LandingView: View {
    @State private var searchText = ""

    var filteredCoreComponents: [ComponentItem] {
        if searchText.isEmpty {
            return ComponentData.coreComponents
        }
        return ComponentData.coreComponents.filter {
            $0.name.localizedCaseInsensitiveContains(searchText)
        }
    }

    var filteredOtherComponents: [ComponentItem] {
        if searchText.isEmpty {
            return ComponentData.otherComponents
        }
        return ComponentData.otherComponents.filter {
            $0.name.localizedCaseInsensitiveContains(searchText)
        }
    }

    var body: some View {
        NavigationStack {
            List {
                // Core Component List section
                Section {
                    ForEach(filteredCoreComponents) { component in
                        NavigationLink {
                            destinationView(for: component)
                        } label: {
                            Text(component.name)
                                .font(.body)
                                .foregroundColor(Color(hex: "#242424"))
                        }
                        .listRowInsets(EdgeInsets(
                            top: 0, leading: 20, bottom: 0, trailing: 16
                        ))
                        .frame(height: 48)
                    }
                } header: {
                    Text("Core Component List")
                        .font(.subheadline)
                        .foregroundColor(Color(hex: "#5d5d5d"))
                        .textCase(nil)
                }

                // Others section
                Section {
                    ForEach(filteredOtherComponents) { component in
                        NavigationLink {
                            destinationView(for: component)
                        } label: {
                            Text(component.name)
                                .font(.body)
                                .foregroundColor(Color(hex: "#242424"))
                        }
                        .listRowInsets(EdgeInsets(
                            top: 0, leading: 20, bottom: 0, trailing: 16
                        ))
                        .frame(height: 48)
                    }
                } header: {
                    Text("Others")
                        .font(.subheadline)
                        .foregroundColor(Color(hex: "#5d5d5d"))
                        .textCase(nil)
                }
            }
            .listStyle(.plain)
            .navigationTitle("Bebop UI")
            .searchable(text: $searchText, prompt: "Placeholder")
        }
    }

    @ViewBuilder
    func destinationView(for component: ComponentItem) -> some View {
        switch component.name {
        case "App Bar":
            AppBarDemoView()
        default:
            // Placeholder for components not yet built
            Text("\(component.name) — Coming Soon")
                .font(.title2)
                .foregroundColor(Color(hex: "#6f6f6f"))
                .navigationTitle(component.name)
        }
    }
}

// Helper to use hex colors easily
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet(charactersIn: "#"))
        let scanner = Scanner(string: hex)
        var rgbValue: UInt64 = 0
        scanner.scanHexInt64(&rgbValue)

        let r = Double((rgbValue & 0xFF0000) >> 16) / 255.0
        let g = Double((rgbValue & 0x00FF00) >> 8) / 255.0
        let b = Double(rgbValue & 0x0000FF) / 255.0

        self.init(red: r, green: g, blue: b)
    }
}

#Preview {
    LandingView()
}
