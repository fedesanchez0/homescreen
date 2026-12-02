import SwiftUI

struct RetroWidget: View {
  var size: WidgetSize
  var completionTrigger: Int = 0
  var flipTrigger: Int = 0

  @AppStorage("widgetCorner") private var widgetCorner: Double = 28

  @State private var rotation: Double = 0

  private var showingFront: Bool {
    let normalized = rotation.truncatingRemainder(dividingBy: 360)
    let r = normalized < 0 ? normalized + 360 : normalized
    return r < 90 || r > 270
  }

  var body: some View {
    ZStack {
      WWDCFrontFace()
        .clipShape(RoundedRectangle(cornerRadius: widgetCorner, style: .continuous))
        .opacity(showingFront ? 1 : 0)

      WWDCDaysFace(days: 42)
        .clipShape(RoundedRectangle(cornerRadius: widgetCorner, style: .continuous))
        .opacity(showingFront ? 0 : 1)
        .rotation3DEffect(.degrees(180), axis: (x: 0, y: 1, z: 0))
    }
    .rotation3DEffect(.degrees(rotation), axis: (x: 0, y: 1, z: 0))
    .contentShape(Rectangle())
    .onTapGesture { flipCard() }
    .onChange(of: flipTrigger) { _, newValue in
      guard newValue > 0 else { return }
      flipCard()
    }
  }

  private func flipCard() {
    let haptic = UIImpactFeedbackGenerator(style: .light)
    haptic.impactOccurred()
    withAnimation(.spring(duration: 0.7, bounce: 0.18)) {
      rotation += 180
    }
  }
}

struct WWDCFrontFace: View {
  var body: some View {
    ZStack {
      Color.black

      if let ui = UIImage(named: "wwdc") {
        Image(uiImage: ui)
          .resizable()
          .scaledToFill()
      }
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .environment(\.colorScheme, .dark)
  }
}

struct WWDCDaysFace: View {
  var days: Int

  var body: some View {
    ZStack {
      LinearGradient(
        colors: [
          Color(red: 0.05, green: 0.05, blue: 0.06),
          Color(red: 0.10, green: 0.08, blue: 0.14)
        ],
        startPoint: .top,
        endPoint: .bottom
      )

      RadialGradient(
        colors: [
          Color(red: 1.00, green: 0.78, blue: 0.30).opacity(0.55),
          Color(red: 1.00, green: 0.50, blue: 0.20).opacity(0.18),
          Color.clear
        ],
        center: UnitPoint(x: 0.5, y: 1.05),
        startRadius: 2,
        endRadius: 130
      )
      .blur(radius: 28)
      .blendMode(.plusLighter)
      .allowsHitTesting(false)

      VStack(spacing: 0) {
        HStack(spacing: 4) {
          Image(systemName: "calendar")
            .font(.system(size: 9, weight: .bold))
            .foregroundStyle(.white.opacity(0.7))
          Text("WWDC26")
            .font(.system(size: 10, weight: .bold))
            .tracking(0.4)
            .foregroundStyle(.white.opacity(0.85))
        }
        .padding(.top, 12)

        Spacer(minLength: 0)

        Text("\(days)")
          .font(.system(size: 96, weight: .bold, design: .rounded))
          .foregroundStyle(
            LinearGradient(
              colors: [
                Color.white,
                Color(red: 1.00, green: 0.85, blue: 0.55)
              ],
              startPoint: .top,
              endPoint: .bottom
            )
          )
          .lineLimit(1)

        Spacer(minLength: 0)

        Text("June 8, 2026")
          .font(.system(size: 10, weight: .semibold))
          .foregroundStyle(.white.opacity(0.55))
          .padding(.bottom, 12)
      }
      .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    .environment(\.colorScheme, .dark)
  }
}

