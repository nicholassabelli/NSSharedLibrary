import SwiftUI

public enum ThemeOption: String, CaseIterable, Identifiable {
    case system
    case light
    case dark

    public var id: String { rawValue }

    public var title: String {
        switch self {
        case .system:
            return "System"
        case .light:
            return "Light"
        case .dark:
            return "Dark"
        }
    }

    public var colorScheme: ColorScheme? {
        switch self {
        case .system:
            return nil
        case .light:
            return .light
        case .dark:
            return .dark
        }
    }
}

public enum AccentOption: String, CaseIterable, Identifiable {
    case red
    case orange
    case yellow
    case green
    case mint
    case teal
    case cyan
    case blue
    case indigo
    case purple
    case pink
    case brown
    case gray
//    case black
//    case white

    public var id: String { rawValue }

    public var title: String {
        rawValue.capitalized
    }

    public var color: Color {
        switch self {
        case .red:
            return .red
        case .blue:
            return .blue
        case .green:
            return .green
        case .orange:
            return .orange
        case .yellow:
            return .yellow
        case .pink:
            return .pink
        case .purple:
            return .purple
        case .teal:
            return .teal
        case .mint:
            return .mint
        case .cyan:
            return .cyan
        case .indigo:
            return .indigo
        case .brown:
            return .brown
        case .gray:
            return .gray
//        case .black:
//            return .black
//        case .white:
//            return .white
        }
    }
}

@MainActor
public final class ThemeSettings: ObservableObject {
    @AppStorage("theme.option") private var storedTheme = ThemeOption.system.rawValue
    @AppStorage("theme.accent") private var storedAccent = AccentOption.blue.rawValue

    @Published public var theme: ThemeOption = .system
    @Published public var accent: AccentOption = .blue

    public init() {
        theme = ThemeOption(rawValue: storedTheme) ?? .system
        accent = AccentOption(rawValue: storedAccent) ?? .blue
    }

    public func updateTheme(_ newTheme: ThemeOption) {
        theme = newTheme
        storedTheme = newTheme.rawValue
    }

    public func updateAccent(_ newAccent: AccentOption) {
        accent = newAccent
        storedAccent = newAccent.rawValue
    }
}
