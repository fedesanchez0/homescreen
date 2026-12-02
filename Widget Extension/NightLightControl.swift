import SwiftUI
import WidgetKit

struct NightLightControl: ControlWidget {
  var body: some ControlWidgetConfiguration {
    StaticControlConfiguration(
      kind: "app.bitrig.new.8c1a86d4-d4a4-4dd2-acc3-6f5662c8f227.night-light"
    ) {
      ControlWidgetToggle(
        "Night Light",
        isOn: UserDefaults.standard.bool(forKey: "babyNightLight"),
        action: ToggleNightLightIntent()
      ) { isOn in
        Label(isOn ? "Lit" : "Night Light", systemImage: "lamp.table.fill")
      }
    }
    .displayName("Night Light")
    .description("Toggle the nursery night light.")
  }
}
