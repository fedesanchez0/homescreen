import SwiftUI
import WidgetKit

@main
struct NapTrackerBundle: WidgetBundle {
  var body: some Widget {
    StartNapControl()
    LogFeedingControl()
    LogDiaperControl()
    LogNoteControl()
    WhiteNoiseControl()
    NightLightControl()
    LogWakeControl()
    LogBathControl()
  }
}
