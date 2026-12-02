import AppIntents
import Foundation

struct ToggleNapIntent: SetValueIntent {
  static var title: LocalizedStringResource = "Toggle Nap"

  @Parameter(title: "Napping")
  var value: Bool

  func perform() async throws -> some IntentResult {
    let defaults = UserDefaults.standard
    defaults.set(value, forKey: "babyIsNapping")
    if value {
      defaults.set(Date(), forKey: "babyNapStart")
    } else {
      defaults.removeObject(forKey: "babyNapStart")
    }
    return .result()
  }
}

struct LogFeedingIntent: AppIntent {
  static var title: LocalizedStringResource = "Log Feeding"
  static var openAppWhenRun: Bool = true

  func perform() async throws -> some IntentResult {
    UserDefaults.standard.set(Date(), forKey: "babyLastFeeding")
    return .result()
  }
}

struct LogDiaperIntent: AppIntent {
  static var title: LocalizedStringResource = "Log Diaper Change"
  static var openAppWhenRun: Bool = true

  func perform() async throws -> some IntentResult {
    UserDefaults.standard.set(Date(), forKey: "babyLastDiaper")
    return .result()
  }
}

struct LogNoteIntent: AppIntent {
  static var title: LocalizedStringResource = "Add Note"
  static var openAppWhenRun: Bool = true

  func perform() async throws -> some IntentResult {
    UserDefaults.standard.set(Date(), forKey: "babyOpenNote")
    return .result()
  }
}

struct ToggleWhiteNoiseIntent: SetValueIntent {
  static var title: LocalizedStringResource = "Toggle White Noise"

  @Parameter(title: "Playing")
  var value: Bool

  func perform() async throws -> some IntentResult {
    UserDefaults.standard.set(value, forKey: "babyWhiteNoise")
    return .result()
  }
}

struct ToggleNightLightIntent: SetValueIntent {
  static var title: LocalizedStringResource = "Toggle Night Light"

  @Parameter(title: "On")
  var value: Bool

  func perform() async throws -> some IntentResult {
    UserDefaults.standard.set(value, forKey: "babyNightLight")
    return .result()
  }
}

struct LogWakeIntent: AppIntent {
  static var title: LocalizedStringResource = "Log Wake Up"
  static var openAppWhenRun: Bool = true

  func perform() async throws -> some IntentResult {
    UserDefaults.standard.set(Date(), forKey: "babyLastWake")
    UserDefaults.standard.set(false, forKey: "babyIsNapping")
    return .result()
  }
}

struct LogBathIntent: AppIntent {
  static var title: LocalizedStringResource = "Log Bath"
  static var openAppWhenRun: Bool = true

  func perform() async throws -> some IntentResult {
    UserDefaults.standard.set(Date(), forKey: "babyLastBath")
    return .result()
  }
}
