import SwiftUI

public struct ThemePickerView: View {
    @EnvironmentObject private var settings: ThemeSettings

    public init() {}

    public var body: some View {
        NavigationStack {
            Form {
                Section("Appearance") {
                    Picker("Theme", selection: Binding(
                        get: { settings.theme },
                        set: { settings.updateTheme($0) }
                    )) {
                        ForEach(ThemeOption.allCases) { option in
                            Text(option.title).tag(option)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                Section("Accent Color") {
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 44))], spacing: 12) {
                        ForEach(AccentOption.allCases) { option in
                            Button {
                                settings.updateAccent(option)
                            } label: {
                                ZStack {
                                    Circle()
                                        .fill(option.color)
                                        .frame(width: 36, height: 36)

                                    if settings.accent == option {
                                        Image(systemName: "checkmark")
                                            .font(.caption.weight(.bold))
                                            .foregroundStyle(.white)
                                    }
                                }
                                .frame(width: 44, height: 44)
                                .accessibilityLabel(option.title)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.vertical, 4)
                }

                Section("Preview") {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Accent Demo")
                            .font(.headline)

                        HStack(spacing: 12) {
                            Button("Primary") {}
                                .buttonStyle(.borderedProminent)
                            Button("Secondary") {}
                                .buttonStyle(.bordered)
                        }

                        Toggle("Sample Toggle", isOn: .constant(true))
                        ProgressView(value: 0.6)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.vertical, 4)
                }
            }
            .navigationTitle("Theme Picker")
        }
        .preferredColorScheme(settings.theme.colorScheme)
        .tint(settings.accent.color)
    }
}

#Preview("System / Blue") {
    ThemePickerView()
        .environmentObject(ThemeSettings())
}

#Preview("Light / Orange") {
    let settings = ThemeSettings()
    settings.updateTheme(.light)
    settings.updateAccent(.orange)
    return ThemePickerView()
        .environmentObject(settings)
}

#Preview("Dark / Purple") {
    let settings = ThemeSettings()
    settings.updateTheme(.dark)
    settings.updateAccent(.purple)
    return ThemePickerView()
        .environmentObject(settings)
}
