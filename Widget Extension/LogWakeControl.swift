import SwiftUI
import WidgetKit

struct LogWakeControl: ControlWidget {
  var body: some ControlWidgetConfiguration {
    StaticControlConfiguration(
      kind: "app.bitrig.new.8c1a86d4-d4a4-4dd2-acc3-6f5662c8f227.log-wake"
    ) {
      ControlWidgetButton(action: LogWakeIntent()) {
        Label("Wake Up", systemImage: "sun.max.fill")
      }
    }
    .displayName("Log Wake Up")
    .description("Mark the end of a nap.")
  }
}
