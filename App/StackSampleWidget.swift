import SwiftUI

struct StackSampleWidget: View {
  var sample: StackSample
  var habitTapTrigger: Int = 0

  var body: some View {
    switch sample.kind {
    case .habit:
      HabitWidget(tapTrigger: habitTapTrigger)
    case .photo(let photo):
      PhotoCardWidget(photo: photo)
    }
  }
}

struct PhotoCardWidget: View {
  var photo: GlassPhoto

  @AppStorage("photosHPad") private var hPad: Double = 20
  @AppStorage("photosVPad") private var vPad: Double = 20
  @AppStorage("photosOverlay") private var overlay: Double = 0.55

  var body: some View {
    ZStack {
      PhotoBackground(photo: photo)

      LinearGradient(
        colors: [.clear, .black.opacity(overlay)],
        startPoint: .center,
        endPoint: .bottom
      )

      VStack(alignment: .leading, spacing: 0) {
        Spacer(minLength: 0)

        VStack(alignment: .leading, spacing: 3) {
          Text(photo.title)
            .font(.system(size: 15, weight: .semibold))
            .foregroundStyle(.white)
            .lineLimit(1)
          Text(photo.author)
            .font(.system(size: 12, weight: .medium))
            .foregroundStyle(.white.opacity(0.92))
            .lineLimit(1)
          Text(photo.camera)
            .font(.system(size: 10.5, weight: .medium))
            .foregroundStyle(.white.opacity(0.72))
            .lineLimit(1)
        }
      }
      .padding(.horizontal, hPad)
      .padding(.vertical, vPad)
      .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }
    .environment(\.colorScheme, .dark)
  }
}

struct PhotoGridWidget: View {
  var photos: [GlassPhoto]

  var body: some View {
    GeometryReader { geo in
      let cellW = (geo.size.width / 3).rounded(.up) + 1
      let cellH = (geo.size.height / 3).rounded(.up) + 1
      VStack(spacing: -1) {
        ForEach(0..<3, id: \.self) { row in
          HStack(spacing: -1) {
            ForEach(0..<3, id: \.self) { col in
              let idx = row * 3 + col
              let p = photos[idx % photos.count]
              PhotoTile(photo: p)
                .frame(width: cellW, height: cellH)
            }
          }
        }
      }
      .frame(width: geo.size.width, height: geo.size.height, alignment: .topLeading)
      .clipped()
    }
    .environment(\.colorScheme, .dark)
  }
}

struct PhotoTile: View {
  var photo: GlassPhoto

  var body: some View {
    PhotoBackground(photo: photo)
  }
}

struct PhotoBackground: View {
  var photo: GlassPhoto

  var body: some View {
    GeometryReader { geo in
      Group {
        if let img = photo.uiImage {
          Image(uiImage: img)
            .resizable()
            .scaledToFill()
            .frame(width: geo.size.width, height: geo.size.height)
            .clipped()
        } else {
          LinearGradient(
            colors: [photo.fallbackTop, photo.fallbackBottom],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
          )
        }
      }
      .frame(width: geo.size.width, height: geo.size.height)
      .grayscale(1)
    }
  }
}

struct StackPaginationDots: View {
  var count: Int
  var activeIndex: Int

  var body: some View {
    VStack(spacing: 5) {
      ForEach(0..<count, id: \.self) { i in
        Circle()
          .fill(.white.opacity(i == activeIndex ? 0.95 : 0.4))
          .frame(width: 5, height: 5)
      }
    }
  }
}

struct StackGrabber: View {
  var size: CGFloat = 22

  var body: some View {
    RoundedRectangle(cornerRadius: size / 2.4, style: .continuous)
      .fill(.white.opacity(0.18))
      .frame(width: size, height: size)
      .background(UIKitGlassBackground(cornerRadius: size / 2.4))
      .overlay {
        RoundedRectangle(cornerRadius: size / 2.4, style: .continuous)
          .strokeBorder(
            LinearGradient(
              colors: [
                .white.opacity(0.5),
                .white.opacity(0.05),
                .white.opacity(0.35)
              ],
              startPoint: .topLeading,
              endPoint: .bottomTrailing
            ),
            lineWidth: 0.6
          )
          .blendMode(.plusLighter)
      }
      .clipShape(RoundedRectangle(cornerRadius: size / 2.4, style: .continuous))
      .shadow(color: .black.opacity(0.15), radius: 3, x: 0, y: 1)
  }
}
