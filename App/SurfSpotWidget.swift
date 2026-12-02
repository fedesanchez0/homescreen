import SwiftUI

struct SurfSpotWidget: View {
  var size: WidgetSize
  var entryIndex: Int = 0

  @AppStorage("surfC1R") private var c1R: Double = 0.04
  @AppStorage("surfC1G") private var c1G: Double = 0.10
  @AppStorage("surfC1B") private var c1B: Double = 0.24
  @AppStorage("surfC2R") private var c2R: Double = 0.03
  @AppStorage("surfC2G") private var c2G: Double = 0.08
  @AppStorage("surfC2B") private var c2B: Double = 0.18
  @AppStorage("surfC3R") private var c3R: Double = 0.02
  @AppStorage("surfC3G") private var c3G: Double = 0.05
  @AppStorage("surfC3B") private var c3B: Double = 0.12
  @AppStorage("surfHPad") private var hPad: Double = 14
  @AppStorage("surfVPad") private var vPad: Double = 14

  private var entry: SleepEntry { SleepEntry.samples[entryIndex % SleepEntry.samples.count] }
  private var accent: Color { Color(red: 0.40, green: 1.00, blue: 0.92) }

  var body: some View {
    ZStack {
      LinearGradient(
        colors: [
          Color(red: c1R, green: c1G, blue: c1B),
          Color(red: c2R, green: c2G, blue: c2B),
          Color(red: c3R, green: c3G, blue: c3B)
        ],
        startPoint: .top,
        endPoint: .bottom
      )

      VStack(alignment: .leading, spacing: spacingTop) {
        HStack(alignment: .firstTextBaseline, spacing: 6) {
          Image(systemName: "alarm.fill")
            .font(.system(size: badgeIconSize, weight: .bold))
            .foregroundStyle(accent)
          Text("Time Asleep")
            .font(.system(size: titleSize, weight: .bold))
            .foregroundStyle(accent)
            .lineLimit(1)
            .minimumScaleFactor(0.8)
          Spacer(minLength: 0)
        }

        SleepBarChart(buckets: entry.buckets, accent: accent)
          .frame(maxWidth: .infinity)
          .frame(height: chartHeight)

        if size != .small {
          AxisLabels(labels: ["10PM", "12AM", "2AM", "4AM", "6AM"], font: footerSize)
        }

        Spacer(minLength: 0)

        VStack(alignment: .leading, spacing: 2) {
          Text(entry.dateLabel)
            .font(.system(size: subtitleSize, weight: .bold))
            .foregroundStyle(accent)
            .contentTransition(.numericText())

          HStack(alignment: .firstTextBaseline, spacing: 4) {
            Text("\(entry.hours)")
              .font(.system(size: bigNumberSize, weight: .bold))
              .foregroundStyle(.white)
              .contentTransition(.numericText(value: Double(entry.hours)))
            Text("HR")
              .font(.system(size: ftSize, weight: .bold))
              .foregroundStyle(.white)
            Text("\(entry.minutes)")
              .font(.system(size: bigNumberSize, weight: .bold))
              .foregroundStyle(.white)
              .contentTransition(.numericText(value: Double(entry.minutes)))
            Text("MIN")
              .font(.system(size: ftSize, weight: .bold))
              .foregroundStyle(.white)
          }

          Text(entry.rangeLabel)
            .font(.system(size: footerSize, weight: .medium))
            .foregroundStyle(.white.opacity(0.65))
            .lineLimit(1)
            .contentTransition(.numericText())
        }
      }
      .padding(.horizontal, hPad)
      .padding(.vertical, vPad)
      .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
      .animation(.snappy, value: entryIndex)
    }
    .environment(\.colorScheme, .dark)
  }

  private var spacingTop: CGFloat {
    switch size {
    case .small: return 5
    case .medium: return 6
    case .large: return 10
    }
  }

  private var chartHeight: CGFloat {
    switch size {
    case .small: return 18
    case .medium: return 24
    case .large: return 60
    }
  }

  private var badgeIconSize: CGFloat {
    switch size {
    case .small: return 12
    case .medium: return 14
    case .large: return 22
    }
  }

  private var titleSize: CGFloat {
    switch size {
    case .small: return 12
    case .medium: return 14
    case .large: return 20
    }
  }

  private var subtitleSize: CGFloat {
    switch size {
    case .small: return 11
    case .medium: return 13
    case .large: return 16
    }
  }

  private var bigNumberSize: CGFloat {
    switch size {
    case .small: return 22
    case .medium: return 30
    case .large: return 44
    }
  }

  private var ftSize: CGFloat {
    switch size {
    case .small: return 10
    case .medium: return 13
    case .large: return 17
    }
  }

  private var footerSize: CGFloat {
    switch size {
    case .small: return 9
    case .medium: return 10
    case .large: return 12
    }
  }
}

private struct SleepBarChart: View {
  var buckets: [Double]
  var accent: Color

  var body: some View {
    GeometryReader { geo in
      let count = max(buckets.count, 1)
      let totalGap: CGFloat = CGFloat(count - 1) * 2
      let w = max(0, (geo.size.width - totalGap) / CGFloat(count))
      HStack(spacing: 2) {
        ForEach(Array(buckets.enumerated()), id: \.offset) { _, value in
          RoundedRectangle(cornerRadius: 2.5, style: .continuous)
            .fill(
              LinearGradient(
                colors: [accent, accent.opacity(0.85)],
                startPoint: .top,
                endPoint: .bottom
              )
            )
            .frame(width: w, height: max(3, geo.size.height * CGFloat(value)))
            .frame(maxHeight: .infinity, alignment: .center)
        }
      }
    }
  }
}

private struct AxisLabels: View {
  var labels: [String]
  var font: CGFloat

  var body: some View {
    HStack {
      ForEach(Array(labels.enumerated()), id: \.offset) { i, label in
        Text(label)
          .font(.system(size: font, weight: .medium))
          .foregroundStyle(.white.opacity(0.45))
        if i < labels.count - 1 { Spacer(minLength: 0) }
      }
    }
  }
}

struct SleepEntry {
  var dateLabel: String
  var hours: Int
  var minutes: Int
  var rangeLabel: String
  var buckets: [Double]

  static let samples: [SleepEntry] = [
    SleepEntry(
      dateLabel: "Yesterday",
      hours: 7,
      minutes: 26,
      rangeLabel: "10:55 PM – 6:26 AM",
      buckets: [0.10, 0.55, 0.78, 0.92, 0.95, 0.90, 0.88, 0.92, 0.85, 0.40, 0.50, 0.32]
    ),
    SleepEntry(
      dateLabel: "Today",
      hours: 8,
      minutes: 12,
      rangeLabel: "10:32 PM – 6:44 AM",
      buckets: [0.18, 0.62, 0.85, 0.95, 0.98, 0.93, 0.92, 0.96, 0.90, 0.55, 0.48, 0.28]
    )
  ]
}
