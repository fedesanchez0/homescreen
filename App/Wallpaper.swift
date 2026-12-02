import SwiftUI

struct Wallpaper: View {
  @AppStorage("wpSkyR") private var skyR: Double = 0.439
  @AppStorage("wpSkyG") private var skyG: Double = 0.286
  @AppStorage("wpSkyB") private var skyB: Double = 0.733
  @AppStorage("wpPeachR") private var peachR: Double = 1.000
  @AppStorage("wpPeachG") private var peachG: Double = 0.408
  @AppStorage("wpPeachB") private var peachB: Double = 0.420
  @AppStorage("wpDuneR") private var duneR: Double = 1.000
  @AppStorage("wpDuneG") private var duneG: Double = 0.431
  @AppStorage("wpDuneB") private var duneB: Double = 0.243
  @AppStorage("wpShadowR") private var shadowR: Double = 0.65
  @AppStorage("wpShadowG") private var shadowG: Double = 0.20
  @AppStorage("wpShadowB") private var shadowB: Double = 0.50
  @AppStorage("wpBlur") private var blurAmount: Double = 0
  @AppStorage("wpDuneBlur") private var duneBlur: Double = 60
  @AppStorage("wpDuneBlurStart") private var duneBlurStart: Double = 0.30
  @AppStorage("wpDuneBlurEnd") private var duneBlurEnd: Double = 0.55

  @AppStorage("wpHorizonY") private var horizonY: Double = 0.30
  @AppStorage("wpDuneTopY") private var duneTopY: Double = 0.42
  @AppStorage("wpCreaseX") private var creaseX: Double = 0.42
  @AppStorage("wpCreaseY") private var creaseY: Double = 0.52
  @AppStorage("wpRidgeX") private var ridgeX: Double = 0.66
  @AppStorage("wpRidgeY") private var ridgeY: Double = 0.40
  @AppStorage("wpHueRotate") private var hueRotate: Double = 0
  @AppStorage("wpBrightness") private var brightnessAdj: Double = 0
  @AppStorage("wpSaturation") private var saturationAdj: Double = 1.05

  @AppStorage("wpAnimSpeed") private var animSpeed: Double = 0.45
  @AppStorage("wpAnimAmpX") private var animAmpX: Double = 0.07
  @AppStorage("wpAnimAmpY") private var animAmpY: Double = 0.05
  @AppStorage("wpAnimHue") private var animHue: Double = 0
  @AppStorage("wpAnimColorMix") private var animColorMix: Double = 0.22
  @AppStorage("wpAnimEnabled") private var animEnabled: Bool = true

  @AppStorage("wpBlobEnabled") private var blobEnabled: Bool = true
  @AppStorage("wpBlobX") private var blobX: Double = 0.5
  @AppStorage("wpBlobY") private var blobY: Double = 0.88
  @AppStorage("wpBlobSize") private var blobSize: Double = 220
  @AppStorage("wpBlobBlur") private var blobBlur: Double = 8
  @AppStorage("wpBlobOpacity") private var blobOpacity: Double = 1.0
  @AppStorage("wpBlobR") private var blobR: Double = 1.0
  @AppStorage("wpBlobG") private var blobG: Double = 0.78
  @AppStorage("wpBlobB") private var blobB: Double = 0.55
  @AppStorage("wpBlobDriftX") private var blobDriftX: Double = 0.08
  @AppStorage("wpBlobDriftY") private var blobDriftY: Double = 0.03

  @State private var phase: Double = 0
  private let tick = Timer.publish(every: 1.0 / 60.0, on: .main, in: .common).autoconnect()

  var body: some View {
    content
      .onReceive(tick) { _ in
        if animEnabled {
          phase += animSpeed / 60.0
        }
      }
  }

  private var content: some View {
    Group {
      let t = phase
      let s1 = sin(t)
      let s2 = sin(t * 1.27 + 1.3)
      let s3 = sin(t * 0.83 + 2.1)
      let s4 = cos(t * 1.11)
      let s5 = sin(t * 0.61 + 0.7)
      let s6 = cos(t * 0.91 + 2.6)
      let s7 = sin(t * 1.43 + 0.4)
      let s8 = cos(t * 0.71 + 1.9)

      let purple = Color(red: skyR, green: skyG, blue: skyB)
      let coralPink = Color(red: peachR, green: peachG, blue: peachB)
      let coralOrange = Color(red: duneR, green: duneG, blue: duneB)
      let accent = Color(red: shadowR, green: shadowG, blue: shadowB)

      let pp1 = pingPong(t * animColorMix * 0.5)
      let pp2 = pingPong(t * animColorMix * 0.5 + 0.33)
      let pp3 = pingPong(t * animColorMix * 0.5 + 0.66)

      let sky = purple
      let skyHot = mix(purple, coralPink, amount: 0.18 + pp3 * 0.12)
      let pinkSky = mix(purple, coralPink, amount: 0.55 + pp1 * 0.15)
      let peach = mix(coralPink, coralOrange, amount: 0.5 + pp2 * 0.5)
      let bright = mix(coralOrange, coralPink, amount: 0.5 + pp1 * 0.5)
      let dune = mix(coralOrange, coralPink, amount: 0.5 + pp3 * 0.5)
      let duneHot = mix(coralPink, coralOrange, amount: 0.4 + pp2 * 0.4)
      let shadow = mix(accent, purple, amount: 0.3 + pp1 * 0.4)

      let cx = Float(creaseX) + Float(s1 * animAmpX)
      let cy = Float(creaseY) + Float(s2 * animAmpY)
      let rx = Float(ridgeX) + Float(s3 * animAmpX * 0.7)
      let ry = Float(ridgeY) + Float(s4 * animAmpY)
      let dt = Float(duneTopY) + Float(s5 * animAmpY * 0.6)
      let hz = Float(horizonY) + Float(s6 * animAmpY * 0.4)
      let p1x = Float(0.33) + Float(s7 * animAmpX * 0.4)
      let p2x = Float(0.66) + Float(s8 * animAmpX * 0.4)

      let mesh = MeshGradient(
        width: 4, height: 5,
        points: [
          [0, 0], [0.33, 0], [0.66, 0], [1, 0],
          [0, hz * 0.5], [0.33, hz * 0.5],
          [0.66, hz * 0.5], [1, hz * 0.5],
          [0, hz], [p1x, hz],
          [p2x, hz], [1, hz],
          [0, dt + 0.04],
          [cx, cy],
          [rx, ry],
          [1, dt + 0.06],
          [0, 1], [0.33, 1], [0.66, 1], [1, 1]
        ],
        colors: [
          pinkSky, sky.opacity(0.9), sky, skyHot,
          peach.opacity(0.85), pinkSky, sky.opacity(0.85), skyHot,
          bright, peach, peach.opacity(0.7), pinkSky.opacity(0.85),
          peach.opacity(0.5), bright.opacity(0.95), duneHot, dune,
          duneHot, dune, shadow, shadow.opacity(0.95)
        ]
      )

      ZStack {
        mesh
        mesh
          .blur(radius: duneBlur)
          .mask(
            LinearGradient(
              stops: [
                .init(color: .clear, location: duneBlurStart),
                .init(color: .black, location: duneBlurEnd)
              ],
              startPoint: .top,
              endPoint: .bottom
            )
          )

        if blobEnabled {
          GeometryReader { geo in
            let bx = geo.size.width * (blobX + s2 * blobDriftX)
            let by = geo.size.height * (blobY + s4 * blobDriftY)
            Circle()
              .fill(
                RadialGradient(
                  colors: [
                    Color(red: blobR, green: blobG, blue: blobB).opacity(blobOpacity),
                    Color(red: blobR, green: blobG, blue: blobB).opacity(0)
                  ],
                  center: .center,
                  startRadius: 0,
                  endRadius: blobSize / 2
                )
              )
              .frame(width: blobSize, height: blobSize)
              .blur(radius: blobBlur)
              .position(x: bx, y: by)
          }
        }
      }
      .blur(radius: blurAmount)
      .hueRotation(.degrees(hueRotate + s1 * animHue))
      .saturation(saturationAdj)
      .brightness(brightnessAdj)
      .transaction { $0.animation = nil }
    }
    .ignoresSafeArea()
  }

  private func clamp01(_ v: Double) -> Double { min(1, max(0, v)) }

  private func pingPong(_ t: Double) -> Double {
    let raw = abs(2 * (t - floor(t + 0.5)))
    return raw * raw * (3 - 2 * raw)
  }

  private func mix(_ a: Color, _ b: Color, amount: Double) -> Color {
    let k = min(1, max(0, amount))
    let ra = a.resolveRGB()
    let rb = b.resolveRGB()
    return Color(
      red: ra.0 * (1 - k) + rb.0 * k,
      green: ra.1 * (1 - k) + rb.1 * k,
      blue: ra.2 * (1 - k) + rb.2 * k
    )
  }
}

private extension Color {
  func resolveRGB() -> (Double, Double, Double) {
    let ui = UIColor(self)
    var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
    ui.getRed(&r, green: &g, blue: &b, alpha: &a)
    return (Double(r), Double(g), Double(b))
  }
}
