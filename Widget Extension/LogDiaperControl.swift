import SwiftUI
import WidgetKit

struct LogDiaperControl: ControlWidget {
  var body: some ControlWidgetConfiguration {
    StaticControlConfiguration(
      kind: "app.bitrig.new.8c1a86d4-d4a4-4dd2-acc3-6f5662c8f227.log-diaper"
    ) {
      ControlWidgetButton(action: LogDiaperIntent()) {
        Label("Diaper", systemImage: "stroller.fill")
      }
    }
    .displayName("Log Diaper")
    .description("Record a diaper change.")
  }
}
