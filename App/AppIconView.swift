import SwiftUI

struct AppIconView: View {
  var item: AppItem
  var isEditing: Bool
  var wiggleAmount: Double
  var showLabel: Bool = true
  var size: Double = 60
  var cornerRadius: Double = 13.5
  var labelSize: Double = 12
  var labelGap: Double = 5
  var iconShadow: Bool = true
  var isWiggleActive: Bool? = nil
  var wigglePeriod: Double = 0.18

  var body: some View {
    VStack(spacing: labelGap) {
      ZStack(alignment: .topLeading) {
        IconArt(kind: item.kind, size: size, cornerRadius: cornerRadius, shadow: iconShadow)

        if isEditing {
          Image(systemName: "minus")
            .font(.system(size: 13, weight: .heavy))
            .foregroundStyle(Color(white: 0.45))
            .frame(width: 22, height: 22)
            .background(Circle().fill(.regularMaterial).environment(\.colorScheme, .light))
            .overlay(Circle().stroke(Color.black.opacity(0.06), lineWidth: 0.5))
            .offset(x: -8, y: -8)
            .transition(.scale.combined(with: .opacity))
        }
      }

      if showLabel {
        Text(item.name)
          .font(.system(size: labelSize, weight: .medium))
          .foregroundStyle(.white)
          .shadow(color: .black.opacity(0.5), radius: 12.5, x: 0, y: 2)
          .lineLimit(1)
          .fixedSize(horizontal: true, vertical: false)
      }
    }
    .modifier(WiggleModifier(
      active: isWiggleActive ?? isEditing,
      amount: wiggleAmount,
      period: wigglePeriod,
      seed: seedValue
    ))
  }

  private var seedValue: Double {
    let hash = abs(item.id.hashValue)
    return Double(hash % 1000) / 1000.0
  }
}

struct WiggleModifier: ViewModifier {
  var active: Bool
  var amount: Double
  var period: Double = 0.18
  var seed: Double

  func body(content: Content) -> some View {
    TimelineView(.animation(paused: !active)) { context in
      let t = context.date.timeIntervalSinceReferenceDate
      let phase = (t / max(period, 0.05) + seed) * 2 * .pi
      let phaseB = phase + .pi / 2
      let rotation = active ? sin(phase) * amount * 1.6 : 0
      let dx = active ? sin(phaseB) * amount * 0.4 : 0
      let dy = active ? cos(phase) * amount * 0.4 : 0

      content
        .rotationEffect(.degrees(rotation))
        .offset(x: dx, y: dy)
    }
  }
}

struct WidgetJiggleModifier: ViewModifier {
  var active: Bool
  var amount: Double
  var seed: Double

  func body(content: Content) -> some View {
    TimelineView(.animation(paused: !active)) { context in
      let t = context.date.timeIntervalSinceReferenceDate
      let phase = (t / 0.18 + seed) * 2 * .pi
      let phaseB = phase + .pi / 2
      let dx = active ? sin(phaseB) * amount * 1.4 : 0
      let dy = active ? cos(phase) * amount * 1.0 : 0
      let squish = active ? sin(phase) * amount * 0.006 : 0

      content
        .scaleEffect(x: 1 + squish, y: 1 - squish, anchor: .center)
        .offset(x: dx, y: dy)
    }
  }
}
