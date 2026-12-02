import SwiftUI
import UIKit

struct IconArt: View {
  var kind: IconKind
  var size: Double = 60
  var cornerRadius: Double = 13.5
  var shadow: Bool = true

  var body: some View {
    Group {
      if let ui = UIImage(named: imageName) {
        Image(uiImage: ui).resizable().scaledToFill()
      } else {
        Color.gray
      }
    }
    .frame(width: size, height: size)
    .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
    .shadow(color: .black.opacity(shadow ? 0.18 : 0), radius: shadow ? 5 : 0, x: 0, y: shadow ? 2 : 0)
  }

  private var imageName: String {
    switch kind {
    case .music: return "music"
    case .messages: return "messages"
    case .raindrop: return "raindrop"
    case .bitrig: return "bitrig"
    case .testflight: return "testflight"
    case .reeder: return "reeder"
    case .clock: return "clock"
    case .things: return "things"
    case .mela: return "mela"
    case .mail: return "mail"
    case .camera: return "camera"
    case .photos: return "photos"
    case .fantastical: return "fantastical"
    case .maps: return "maps"
    case .weather: return "weather"
    case .retro: return "days"
    case .glass: return "glass"
    case .pool: return "pool"
    case .haptic: return "haptic"
    case .craft: return "craft"
    }
  }
}
