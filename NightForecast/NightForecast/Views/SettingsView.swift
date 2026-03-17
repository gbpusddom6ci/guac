import SwiftUI

struct SettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var store: NightForecastStore
    @State private var reminderTime = NightForecastSettings.default.reminderDate

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Ritual Settings")
                            .font(.largeTitle.weight(.black))
                            .foregroundStyle(.white)
                        Text("Keep the archive truthful, set the morning cue, and make the ritual easier to return to tomorrow.")
                            .font(.subheadline)
                            .foregroundStyle(.white.opacity(0.76))
                    }

                    VStack(alignment: .leading, spacing: 16) {
                        Toggle(isOn: reminderToggle) {
                            VStack(alignment: .leading, spacing: 6) {
                                Text("Morning reminder")
                                    .font(.headline.weight(.bold))
                                    .foregroundStyle(.white)
                                Text(store.settings.remindersEnabled ? "Scheduled for \(store.settings.reminderLabel)." : "Opt in to one gentle reminder before the dream fades.")
                                    .font(.subheadline)
                                    .foregroundStyle(.white.opacity(0.74))
                            }
                        }
                        .tint(Color(red: 0.58, green: 0.99, blue: 0.93))

                        VStack(alignment: .leading, spacing: 10) {
                            Text("Reminder time")
                                .font(.subheadline.weight(.semibold))
                                .foregroundStyle(.white.opacity(0.8))

                            DatePicker(
                                "Reminder time",
                                selection: $reminderTime,
                                displayedComponents: .hourAndMinute
                            )
                            .datePickerStyle(.wheel)
                            .labelsHidden()
                            .disabled(!store.settings.remindersEnabled)
                            .opacity(store.settings.remindersEnabled ? 1 : 0.4)
                            .onChange(of: reminderTime) { _, newValue in
                                Task {
                                    await store.updateMorningReminderTime(newValue)
                                }
                            }
                        }

                        if let reminderNotice = store.reminderNotice {
                            Text(reminderNotice)
                                .font(.caption)
                                .foregroundStyle(.white.opacity(0.76))
                        }
                    }
                    .panelCard()

                    VStack(alignment: .leading, spacing: 14) {
                        Text("Continuity layer")
                            .font(.headline.weight(.bold))
                            .foregroundStyle(.white)
                        Text("This build now writes a private ritual snapshot behind the scenes so future widget and sync surfaces can read from one truthful archive.")
                            .font(.subheadline)
                            .foregroundStyle(.white.opacity(0.74))
                        Text("The current slice stays local-first: no account system, no cloud dependency, and no launch-lane rewrite.")
                            .font(.caption)
                            .foregroundStyle(.white.opacity(0.64))
                    }
                    .panelCard()

                    VStack(alignment: .leading, spacing: 14) {
                        Text("Share surface")
                            .font(.headline.weight(.bold))
                            .foregroundStyle(.white)
                        Text("Forecast cards can now export as collectible image cards from the Ritual and Archive flows. Widgets stay intentionally deferred until the shared truth layer is battle-tested.")
                            .font(.subheadline)
                            .foregroundStyle(.white.opacity(0.74))
                    }
                    .panelCard()
                }
                .padding(.horizontal, 20)
                .padding(.top, 18)
                .padding(.bottom, 28)
            }
            .background(NightBackground())
            .navigationTitle("Settings")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                    .foregroundStyle(.white)
                }
            }
            .onAppear {
                reminderTime = store.settings.reminderDate
            }
        }
    }

    private var reminderToggle: Binding<Bool> {
        Binding(
            get: { store.settings.remindersEnabled },
            set: { isEnabled in
                Task {
                    await store.updateMorningReminderEnabled(isEnabled)
                    reminderTime = store.settings.reminderDate
                }
            }
        )
    }
}
