import SwiftUI
import UIKit

struct UIKitGlassBackground: UIViewRepresentable {
  var cornerRadius: CGFloat

  func makeUIView(context: Context) -> UIVisualEffectView {
    let view = UIVisualEffectView()
    view.effect = UIGlassEffect()
    view.cornerConfiguration = .corners(radius: UICornerRadius(floatLiteral: cornerRadius))
    return view
  }

  func updateUIView(_ uiView: UIVisualEffectView, context: Context) {
    uiView.cornerConfiguration = .corners(radius: UICornerRadius(floatLiteral: cornerRadius))
  }
}
