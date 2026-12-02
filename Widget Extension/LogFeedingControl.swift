import SwiftUI
import WidgetKit

struct LogFeedingControl: ControlWidget {
  var body: some ControlWidgetConfiguration {
    StaticControlConfiguration(
      kind: "app.bitrig.new.8c1a86d4-d4a4-4dd2-acc3-6f5662c8f227.log-feeding"
    ) {
      ControlWidgetButton(action: LogFeedingIntent()) {
        Label("Log Feeding", systemImage: "drop.fill")
      }
    }
    .displayName("Log Feeding")
    .description("Record a feeding for your baby.")
  }
}
