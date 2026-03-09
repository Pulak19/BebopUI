//
//  AppBarDemoView.swift
//  BebopUI
//
//  Created by Pulak Anand on 09/03/26.
//

import SwiftUI

// The possible header styles from your Figma design
enum AppBarHeaderStyle: String, CaseIterable {
    case primary = "Primary"
    case primaryShy = "Primary Shy"
    case secondary = "Secondary"
}

struct AppBarDemoView: View {
    @State private var headerStyle: AppBarHeaderStyle = .primaryShy
    @State private var splitAction: Bool = false
    @State private var isParameterExpanded: Bool = true

    var body: some View {
        VStack(spacing: 0) {
            // ── Parameter Controls (top section) ──
            parameterControls

            Divider()
                .background(Color(hex: "#dedede"))

            // ── Live Preview (bottom section) ──
            appBarPreview
        }
        .navigationTitle("App Bar")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Parameter Controls

    var parameterControls: some View {
        VStack(spacing: 0) {
            // "Modify Parameters" header
            Button {
                withAnimation {
                    isParameterExpanded.toggle()
                }
            } label: {
                HStack {
                    Text("Modify Parameters")
                        .font(.subheadline)
                        .foregroundColor(Color(hex: "#5d5d5d"))
                    Spacer()
                    Image(systemName: isParameterExpanded
                          ? "chevron.up" : "chevron.down")
                        .font(.caption)
                        .foregroundColor(Color(hex: "#5d5d5d"))
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 16)
            }

            if isParameterExpanded {
                // Header style picker row
                HStack {
                    Text("Header")
                        .font(.body)
                        .foregroundColor(Color(hex: "#242424"))
                    Spacer()
                    Menu {
                        ForEach(AppBarHeaderStyle.allCases, id: \.self) { style in
                            Button {
                                headerStyle = style
                            } label: {
                                HStack {
                                    Text(style.rawValue)
                                    if headerStyle == style {
                                        Image(systemName: "checkmark")
                                    }
                                }
                            }
                        }
                    } label: {
                        Text(headerStyle.rawValue)
                            .font(.body)
                            .foregroundColor(Color(hex: "#5d5d5d"))
                    }
                }
                .frame(height: 48)
                .padding(.horizontal, 20)

                // Split Action toggle row
                HStack {
                    Text("Split Action")
                        .font(.body)
                        .foregroundColor(Color(hex: "#242424"))
                    Spacer()
                    Toggle("", isOn: $splitAction)
                        .labelsHidden()
                        .tint(Color(hex: "#242424"))
                }
                .frame(height: 48)
                .padding(.horizontal, 20)
            }
        }
    }

    // MARK: - Live Preview

    var appBarPreview: some View {
        ScrollView {
            VStack(spacing: 0) {
                // ── Simulated Nav Bar ──
                simulatedNavBar
                    .padding(.bottom, 8)

                // ── Demo Content ──
                demoContent
            }
        }
        .background(Color.white)
    }

    // MARK: - Simulated Navigation Bar

    @ViewBuilder
    var simulatedNavBar: some View {
        switch headerStyle {
        case .primaryShy:
            primaryShyNavBar
        case .primary:
            primaryNavBar
        case .secondary:
            secondaryNavBar
        }
    }

    // Primary Shy: Compact bar with inline title
    var primaryShyNavBar: some View {
        VStack(spacing: 0) {
            HStack {
                // Leading: hamburger menu
                navBarButton(icon: "line.3.horizontal")
                Spacer()
                // Trailing: circle indicators
                HStack(spacing: 12) {
                    if splitAction {
                        navBarButton(icon: "circle")
                        navBarButton(icon: "circle")
                        navBarButton(icon: "circle")
                        navBarButton(icon: "circle")
                    } else {
                        navBarButton(icon: "circle")
                        navBarButton(icon: "circle")
                        navBarButton(icon: "circle")
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 10)

            // Large title "Title"
            HStack {
                Text("Title")
                    .font(.system(size: 28, weight: .bold))
                    .tracking(0.38)
                Spacer()
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 10)
        }
        .background(.ultraThinMaterial)
    }

    // Primary: Large title "Header" below the bar
    var primaryNavBar: some View {
        VStack(spacing: 0) {
            HStack {
                navBarButton(icon: "line.3.horizontal")
                Spacer()
                HStack(spacing: 12) {
                    if splitAction {
                        navBarButton(icon: "circle")
                        navBarButton(icon: "circle")
                        navBarButton(icon: "circle")
                        navBarButton(icon: "circle")
                    } else {
                        navBarButton(icon: "circle")
                        navBarButton(icon: "circle")
                        navBarButton(icon: "circle")
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 10)

            // Large title
            HStack {
                Text("Header")
                    .font(.system(size: 28, weight: .bold))
                    .tracking(0.38)
                Spacer()
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 10)
        }
        .background(.ultraThinMaterial)
    }

    // Secondary: Compact centered title
    var secondaryNavBar: some View {
        VStack(spacing: 0) {
            HStack {
                navBarButton(icon: "chevron.left")
                Spacer()
                Text("App Bar")
                    .font(.system(size: 15, weight: .semibold))
                    .tracking(-0.23)
                Spacer()
                HStack(spacing: 4) {
                    if splitAction {
                        navBarButton(icon: "circle.lefthalf.filled")
                        navBarButton(icon: "ellipsis")
                    } else {
                        navBarButton(icon: "circle.lefthalf.filled")
                        navBarButton(icon: "ellipsis")
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
        }
        .background(.ultraThinMaterial)
    }

    // Glass-style nav bar button
    func navBarButton(icon: String) -> some View {
        Image(systemName: icon)
            .font(.system(size: 17))
            .foregroundColor(Color(hex: "#242424"))
            .frame(width: 44, height: 44)
            .background(.ultraThinMaterial, in: Circle())
    }

    // MARK: - Demo Content (scrollable body below the nav bar)

    var demoContent: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Design is more than aesthetics\u{2014}\n\nit\u{2019}s about solving problems and creating intuitive experiences. A well-crafted interface reduces friction, guides users naturally, and builds trust.")
                .font(.system(size: 17))
                .tracking(-0.43)
                .foregroundColor(Color(hex: "#6f6f6f"))
                .lineSpacing(3)

            // Two images side by side
            HStack(spacing: 10) {
                RoundedRectangle(cornerRadius: 20)
                    .fill(
                        LinearGradient(
                            colors: [Color.blue.opacity(0.1),
                                     Color.purple.opacity(0.1)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(height: 120)
                    .overlay(
                        Image(systemName: "circle.hexagongrid.fill")
                            .font(.largeTitle)
                            .foregroundColor(.blue.opacity(0.3))
                    )

                RoundedRectangle(cornerRadius: 20)
                    .fill(
                        LinearGradient(
                            colors: [Color.pink.opacity(0.1),
                                     Color.orange.opacity(0.1)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(height: 120)
                    .overlay(
                        Image(systemName: "square.stack.3d.up.fill")
                            .font(.largeTitle)
                            .foregroundColor(.pink.opacity(0.3))
                    )
            }

            Text("Usability First")
                .font(.system(size: 20))
                .tracking(-0.45)
                .foregroundColor(Color(hex: "#5d5d5d"))

            Text("Good design prioritizes clarity. Navigation should feel effortless, interactions should be predictable, and feedback should be immediate. Users shouldn\u{2019}t have to think twice about how to complete a task.")
                .font(.system(size: 17))
                .tracking(-0.43)
                .foregroundColor(Color(hex: "#6f6f6f"))
                .lineSpacing(3)

            // Single wide image
            RoundedRectangle(cornerRadius: 20)
                .fill(
                    LinearGradient(
                        colors: [Color.blue.opacity(0.1),
                                 Color.cyan.opacity(0.1)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(height: 240)
                .overlay(
                    Image(systemName: "circle.hexagongrid.fill")
                        .font(.system(size: 50))
                        .foregroundColor(.blue.opacity(0.3))
                )

            Text("Accessibility & Inclusivity")
                .font(.system(size: 20))
                .tracking(-0.45)
                .foregroundColor(Color(hex: "#5d5d5d"))

            Text("Design must serve everyone. Color contrast, readable typography, and assistive technology support ensure that no user is excluded. Accessibility isn\u{2019}t an add-on\u{2014}it\u{2019}s a core principle.")
                .font(.system(size: 17))
                .tracking(-0.43)
                .foregroundColor(Color(hex: "#6f6f6f"))
                .lineSpacing(3)
        }
        .padding(20)
    }
}

#Preview {
    NavigationStack {
        AppBarDemoView()
    }
}
