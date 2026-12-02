import SwiftUI

struct HabitWidget: View {
  var tapTrigger: Int = 0

  @AppStorage("habitsC1R") private var c1R: Double = 0.32
  @AppStorage("habitsC1G") private var c1G: Double = 0.78
  @AppStorage("habitsC1B") private var c1B: Double = 0.40
  @AppStorage("habitsC2R") private var c2R: Double = 0.05
  @AppStorage("habitsC2G") private var c2G: Double = 0.40
  @AppStorage("habitsC2B") private var c2B: Double = 0.20
  @AppStorage("habitsHPad") private var hPad: Double = 14
  @AppStorage("habitsVPad") private var vPad: Double = 13

  @State private var todayDone: Bool = false
  @State private var streak: Int = 12

  private let weeks = 4
  private let daysPerWeek = 7
  private let dayLabels = ["M", "T", "W", "T", "F", "S", "S"]

  private var totalDays: Int { weeks * daysPerWeek }
  private var todayIndex: Int { totalDays - 1 }

  private func filled(for index: Int) -> Bool {
    let distance = todayIndex - index
    if distance == 0 { return todayDone }
    if distance < 0 { return false }
    let pattern: [Int] = [0, 1, 1, 0, 1, 1, 1, 1, 1, 0, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1]
    let p = pattern[distance % pattern.count]
    return p == 1
  }

  var body: some View {
    ZStack {
      LinearGradient(
        colors: [
          Color(red: c1R, green: c1G, blue: c1B),
          Color(red: c2R, green: c2G, blue: c2B)
        ],
        startPoint: .top,
        endPoint: .bottom
      )

      RadialGradient(
        colors: [
          Color(red: 1.00, green: 0.78, blue: 0.30).opacity(0.22),
          Color.clear
        ],
        center: UnitPoint(x: 0.92, y: 0.08),
        startRadius: 2,
        endRadius: 130
      )
      .blendMode(.plusLighter)
      .allowsHitTesting(false)

      VStack(alignment: .leading, spacing: 8) {
        header
        streakGrid
        Spacer(minLength: 0)
        completeButton
      }
      .padding(.horizontal, hPad)
      .padding(.vertical, vPad)
      .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }
    .environment(\.colorScheme, .dark)
    .onChange(of: tapTrigger) { _, newValue in
      guard newValue > 0 else { return }
      simulateTap()
    }
  }

  private func simulateTap() {
    let generator = UIImpactFeedbackGenerator(style: .light)
    generator.impactOccurred()
    withAnimation(.snappy) {
      todayDone = true
      streak += 1
    }
  }

  private var header: some View {
    HStack(alignment: .top) {
      VStack(alignment: .leading, spacing: 1) {
        Text("Meditate")
          .font(.system(size: 14, weight: .bold))
          .foregroundStyle(.white)
        HStack(spacing: 3) {
          Image(systemName: "flame.fill")
            .font(.system(size: 10, weight: .bold))
            .foregroundStyle(Color(red: 1.00, green: 0.78, blue: 0.30))
            .symbolEffect(.bounce, options: .nonRepeating, value: streak)
          Text("\(streak)")
            .font(.system(size: 11, weight: .bold, design: .rounded))
            .foregroundStyle(.white)
            .contentTransition(.numericText(value: Double(streak)))
          Text("day streak")
            .font(.system(size: 11, weight: .medium))
            .foregroundStyle(.white.opacity(0.75))
        }
      }
      Spacer(minLength: 0)

      Image(systemName: "figure.mind.and.body")
        .font(.system(size: 22, weight: .semibold))
        .foregroundStyle(.white.opacity(0.92))
    }
  }

  private var streakGrid: some View {
    GeometryReader { geo in
      let columns = daysPerWeek
      let rows = weeks
      let gap: CGFloat = 3
      let cellW = (geo.size.width - gap * CGFloat(columns - 1)) / CGFloat(columns)
      let cellH = (geo.size.height - gap * CGFloat(rows - 1)) / CGFloat(rows)
      let dotSize = max(4, min(cellW, cellH))

      VStack(spacing: gap) {
        ForEach(0..<rows, id: \.self) { row in
          HStack(spacing: gap) {
            ForEach(0..<columns, id: \.self) { col in
              let index = row * columns + col
              let isToday = index == todayIndex
              let isFilled = filled(for: index)
              ZStack {
                RoundedRectangle(cornerRadius: dotSize * 0.28, style: .continuous)
                  .fill(
                    isFilled
                      ? AnyShapeStyle(LinearGradient(
                          colors: [Color.white.opacity(0.98), Color.white.opacity(0.78)],
                          startPoint: .top,
                          endPoint: .bottom
                        ))
                      : AnyShapeStyle(Color.white.opacity(0.14))
                  )
                  .frame(width: dotSize, height: dotSize)
                if isToday {
                  RoundedRectangle(cornerRadius: dotSize * 0.28, style: .continuous)
                    .strokeBorder(Color(red: 1.00, green: 0.78, blue: 0.30), lineWidth: 1.2)
                    .frame(width: dotSize, height: dotSize)
                }
              }
              .frame(maxWidth: .infinity)
            }
          }
        }
      }
    }
    .frame(height: 46)
  }

  private var completeButton: some View {
    Button {
      let generator = UIImpactFeedbackGenerator(style: .light)
      generator.impactOccurred()
      withAnimation(.snappy) {
        if todayDone {
          todayDone = false
          streak = max(0, streak - 1)
        } else {
          todayDone = true
          streak += 1
        }
      }
    } label: {
      HStack(spacing: 6) {
        Image(systemName: todayDone ? "checkmark.circle.fill" : "circle")
          .font(.system(size: 14, weight: .bold))
          .foregroundStyle(todayDone ? Color(red: 0.05, green: 0.32, blue: 0.18) : .white)
          .symbolEffect(.bounce, options: .nonRepeating, value: todayDone)
        Text(todayDone ? "Marked complete" : "Complete today")
          .font(.system(size: 12, weight: .semibold))
          .foregroundStyle(todayDone ? Color(red: 0.05, green: 0.32, blue: 0.18) : .white)
          .contentTransition(.opacity)
        Spacer(minLength: 0)
      }
      .padding(.horizontal, 10)
      .padding(.vertical, 7)
      .frame(maxWidth: .infinity)
      .background(
        Capsule().fill(todayDone ? Color.white.opacity(0.95) : Color.white.opacity(0.16))
      )
      .overlay(
        Capsule().strokeBorder(Color.white.opacity(todayDone ? 0 : 0.22), lineWidth: 0.6)
      )
    }
    .buttonStyle(.plain)
  }
}
