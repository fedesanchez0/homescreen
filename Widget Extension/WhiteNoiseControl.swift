import SwiftUI
import WidgetKit

struct WhiteNoiseControl: ControlWidget {
  var body: some ControlWidgetConfiguration {
    StaticControlConfiguration(
      kind: "app.bitrig.new.8c1a86d4-d4a4-4dd2-acc3-6f5662c8f227.white-noise"
    ) {
      ControlWidgetToggle(
        "White Noise",
        isOn: UserDefaults.standard.bool(forKey: "babyWhiteNoise"),
        action: ToggleWhiteNoiseIntent()
      ) { isOn in
        Label(isOn ? "Playing" : "White Noise", systemImage: "waveform")
      }
    }
    .displayName("White Noise")
    .description("Play soothing white noise for sleep.")
  }
}
