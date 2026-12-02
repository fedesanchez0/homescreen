import SwiftUI
import WidgetKit

struct LogBathControl: ControlWidget {
  var body: some ControlWidgetConfiguration {
    StaticControlConfiguration(
      kind: "app.bitrig.new.8c1a86d4-d4a4-4dd2-acc3-6f5662c8f227.log-bath"
    ) {
      ControlWidgetButton(action: LogBathIntent()) {
        Label("Bath", systemImage: "bathtub.fill")
      }
    }
    .displayName("Log Bath")
    .description("Record a bath time.")
  }
}
