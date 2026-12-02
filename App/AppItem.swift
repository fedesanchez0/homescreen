import SwiftUI

enum IconKind: Hashable {
  case fantastical
  case photos
  case things
  case reeder
  case maps
  case bitrig
  case craft
  case raindrop
  case messages
  case mail
  case music
  case clock
  case weather
  case mela
  case testflight
  case camera
  case retro
  case glass
  case pool
  case haptic
}

struct AppItem: Identifiable, Hashable {
  var id = UUID()
  var name: String
  var kind: IconKind

  static let grid: [AppItem] = [
    AppItem(name: "Days Until", kind: .retro),
    AppItem(name: "Fantastical", kind: .fantastical),
    AppItem(name: "Photos", kind: .photos),
    AppItem(name: "Camera", kind: .camera),
    AppItem(name: "Mela", kind: .mela),
    AppItem(name: "Things", kind: .things),
    AppItem(name: "Clock", kind: .clock),
    AppItem(name: "Reeder", kind: .reeder),
    AppItem(name: "Pool", kind: .pool),
    AppItem(name: "TestFlight", kind: .testflight),
    AppItem(name: "Maps", kind: .maps),
    AppItem(name: "Haptic", kind: .haptic),
    AppItem(name: "Craft", kind: .craft),
    AppItem(name: "Bitrig", kind: .bitrig),
    AppItem(name: "Glass", kind: .glass),
  ]

  static let dock: [AppItem] = [
    AppItem(name: "Raindrop", kind: .raindrop),
    AppItem(name: "Mail", kind: .mail),
    AppItem(name: "Messages", kind: .messages),
    AppItem(name: "Music", kind: .music),
  ]
}
