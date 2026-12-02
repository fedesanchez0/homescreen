import SwiftUI
import UIKit

struct GlassPhoto: Identifiable, Hashable {
  var id = UUID()
  var title: String
  var author: String
  var camera: String
  var imageName: String
  var fallbackTop: Color
  var fallbackBottom: Color
}

extension GlassPhoto {
  static let curated: [GlassPhoto] = [
    GlassPhoto(
      title: "Alpine Light",
      author: "Eberhard Grossgasteiger",
      camera: "Sony A7 III · 24mm",
      imageName: "unsplash1",
      fallbackTop: Color(red: 0.96, green: 0.42, blue: 0.32),
      fallbackBottom: Color(red: 0.32, green: 0.14, blue: 0.36)
    ),
    GlassPhoto(
      title: "Ridge",
      author: "Kalen Emsley",
      camera: "Canon 5D IV · 35mm",
      imageName: "unsplash2",
      fallbackTop: Color(red: 0.20, green: 0.10, blue: 0.30),
      fallbackBottom: Color(red: 0.98, green: 0.60, blue: 0.32)
    ),
    GlassPhoto(
      title: "Still Water",
      author: "Mark Boss",
      camera: "Fujifilm X-T3 · 23mm",
      imageName: "unsplash3",
      fallbackTop: Color(red: 0.98, green: 0.56, blue: 0.40),
      fallbackBottom: Color(red: 0.40, green: 0.22, blue: 0.62)
    ),
    GlassPhoto(
      title: "Highlands",
      author: "Robert Lukeman",
      camera: "Fujifilm GFX 100 · 45mm",
      imageName: "unsplash10",
      fallbackTop: Color(red: 0.96, green: 0.40, blue: 0.28),
      fallbackBottom: Color(red: 0.20, green: 0.12, blue: 0.34)
    ),
    GlassPhoto(
      title: "First Light",
      author: "Niko Photos",
      camera: "Sony A7R IV · 16mm",
      imageName: "unsplash5",
      fallbackTop: Color(red: 0.99, green: 0.46, blue: 0.30),
      fallbackBottom: Color(red: 0.36, green: 0.18, blue: 0.50)
    ),
    GlassPhoto(
      title: "Drift",
      author: "Tim Stief",
      camera: "Canon R5 · 85mm",
      imageName: "unsplash6",
      fallbackTop: Color(red: 0.42, green: 0.20, blue: 0.58),
      fallbackBottom: Color(red: 1.00, green: 0.54, blue: 0.32)
    ),
    GlassPhoto(
      title: "Headland",
      author: "Sergei Akulich",
      camera: "Sony A7 IV · 35mm",
      imageName: "unsplash7",
      fallbackTop: Color(red: 0.18, green: 0.32, blue: 0.58),
      fallbackBottom: Color(red: 0.94, green: 0.62, blue: 0.34)
    ),
    GlassPhoto(
      title: "Quiet Bay",
      author: "Joshua Earle",
      camera: "Leica Q2 · 28mm",
      imageName: "unsplash8",
      fallbackTop: Color(red: 0.88, green: 0.50, blue: 0.36),
      fallbackBottom: Color(red: 0.22, green: 0.18, blue: 0.46)
    ),
    GlassPhoto(
      title: "Twelve",
      author: "Studio",
      camera: "35mm",
      imageName: "12",
      fallbackTop: Color(red: 0.30, green: 0.18, blue: 0.52),
      fallbackBottom: Color(red: 0.98, green: 0.48, blue: 0.30)
    ),
    GlassPhoto(
      title: "Forest Edge",
      author: "Lukasz Szmigiel",
      camera: "Nikon Z6 II · 50mm",
      imageName: "unsplash4",
      fallbackTop: Color(red: 0.34, green: 0.20, blue: 0.50),
      fallbackBottom: Color(red: 0.96, green: 0.50, blue: 0.38)
    )
  ]

  static func sample(at index: Int) -> GlassPhoto {
    curated[((index % curated.count) + curated.count) % curated.count]
  }

  var uiImage: UIImage? {
    if let direct = UIImage(named: imageName) { return direct }
    for ext in ["jpeg", "jpg", "png"] {
      if let url = Bundle.main.url(forResource: imageName, withExtension: ext),
         let img = UIImage(contentsOfFile: url.path) {
        return img
      }
    }
    return nil
  }
}
