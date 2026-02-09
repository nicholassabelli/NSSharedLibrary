import SwiftUI
import TipKit

public struct ThemePickerView: View {
    @EnvironmentObject private var settings: ThemeSettings
	@Environment(\.colorScheme) var colorScheme

    public init() {}

    public var body: some View {
        NavigationStack {
            Form {
					MyTipView(tip: ThemeCustomizationTip())

                Section("Appearance") {
                    Picker("Theme", selection: Binding(
                        get: { settings.theme },
                        set: { settings.updateTheme($0) }
                    )) {
                        ForEach(ThemeOption.allCases) { option in
                            Text(option.title).tag(option)
                        }
                    }
#if os(macOS)
						.pickerStyle(.radioGroup)
#else
						.pickerStyle(.segmented)
#endif
                }

                Section("Accent Colour") {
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
            .navigationTitle("Theme")
				.formStyle(.grouped)
        }
        .preferredColorScheme(settings.theme.colorScheme)
        .tint(settings.accent.color)
    }
}

private struct MyTipView: View {
	@EnvironmentObject private var settings: ThemeSettings
	@Environment(\.colorScheme) var colorScheme
	var tip: any Tip

	var body: some View {
		let isDark = colorScheme == .dark || settings.theme == .dark

		TipView(tip)
			.listRowInsets(EdgeInsets())
#if os(macOS)
			.padding(-10)
#else
			.if(!isDark) { view in
				view.tipBackground(.white)
			}
#endif
		}
}

private struct ThemeCustomizationTip: Tip {
    var title: Text {
        Text("Theme Customization")
    }

    var message: Text? {
        Text("Personalize the app's look and feel to match your style.")
    }

    var image: Image? {
        Image(systemName: "macwindow.on.rectangle")
    }
}

#Preview("System / Blue") {
    ThemePickerView()
        .environmentObject(ThemeSettings())
			.task {
				try? Tips.resetDatastore()

				try? Tips.configure([
					.displayFrequency(.immediate),
					.datastoreLocation(.applicationDefault)
				])
			}
}

#Preview("Light / Orange") {
    let settings = ThemeSettings()
    settings.updateTheme(.light)
    settings.updateAccent(.orange)
    return ThemePickerView()
        .environmentObject(settings)
			.task {
				try? Tips.resetDatastore()

				try? Tips.configure([
					.displayFrequency(.immediate),
					.datastoreLocation(.applicationDefault)
				])
			}
}

#Preview("Dark / Purple") {
    let settings = ThemeSettings()
    settings.updateTheme(.dark)
    settings.updateAccent(.purple)
    return ThemePickerView()
        .environmentObject(settings)
			.task {
				try? Tips.resetDatastore()

				try? Tips.configure([
					.displayFrequency(.immediate),
					.datastoreLocation(.applicationDefault)
				])
			}
}
