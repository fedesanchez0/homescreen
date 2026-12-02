import SwiftUI
import WidgetKit

struct LogNoteControl: ControlWidget {
  var body: some ControlWidgetConfiguration {
    StaticControlConfiguration(
      kind: "app.bitrig.new.8c1a86d4-d4a4-4dd2-acc3-6f5662c8f227.log-note"
    ) {
      ControlWidgetButton(action: LogNoteIntent()) {
        Label("Note", systemImage: "square.and.pencil")
      }
    }
    .displayName("Add Note")
    .description("Jot a quick note about your baby.")
  }
}
