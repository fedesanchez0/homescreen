import SwiftUI

struct FaceTimeWidget: View {
  var size: WidgetSize

  var body: some View {
    ZStack {
      LinearGradient(
        colors: [
          Color(red: 0.36, green: 0.86, blue: 0.45),
          Color(red: 0.07, green: 0.55, blue: 0.22)
        ],
        startPoint: .top,
        endPoint: .bottom
      )

      VStack(alignment: .leading, spacing: 10) {
        Image(systemName: "video.fill")
          .font(.system(size: iconSize, weight: .semibold))
          .foregroundStyle(.white)
          .shadow(color: .black.opacity(0.15), radius: 3, x: 0, y: 2)

        Spacer(minLength: 0)

        VStack(alignment: .leading, spacing: 2) {
          Text("FaceTime")
            .font(.system(size: titleSize, weight: .semibold))
            .foregroundStyle(.white)
          Text("Tap to call")
            .font(.system(size: subtitleSize, weight: .medium))
            .foregroundStyle(.white.opacity(0.8))
        }
      }
      .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
      .padding(padding)
    }
    .environment(\.colorScheme, .dark)
  }

  private var padding: CGFloat { 18 }

  private var iconSize: CGFloat {
    switch size {
    case .small: return 30
    case .medium: return 38
    case .large: return 56
    }
  }

  private var titleSize: CGFloat {
    switch size {
    case .small: return 15
    case .medium: return 18
    case .large: return 22
    }
  }

  private var subtitleSize: CGFloat {
    switch size {
    case .small: return 11
    case .medium: return 13
    case .large: return 15
    }
  }
}
