import SwiftUI
import WidgetKit

struct StartNapControl: ControlWidget {
  var body: some ControlWidgetConfiguration {
    StaticControlConfiguration(
      kind: "app.bitrig.new.8c1a86d4-d4a4-4dd2-acc3-6f5662c8f227.start-nap"
    ) {
      ControlWidgetToggle(
        "Nap",
        isOn: UserDefaults.standard.bool(forKey: "babyIsNapping"),
        action: ToggleNapIntent()
      ) { isOn in
        Label(isOn ? "Napping" : "Start Nap", systemImage: "moon.fill")
      }
    }
    .displayName("Start Nap")
    .description("Quickly start or stop your baby's nap.")
  }
}
