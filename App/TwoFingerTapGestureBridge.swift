import SwiftUI
import UIKit

struct TwoFingerTapGestureBridge: UIViewRepresentable {
  var action: () -> Void

  func makeCoordinator() -> TwoFingerTapGestureCoordinator {
    TwoFingerTapGestureCoordinator(action: action)
  }

  func makeUIView(context: Context) -> UIView {
    let view = UIView(frame: .zero)
    view.isUserInteractionEnabled = false
    return view
  }

  func updateUIView(_ uiView: UIView, context: Context) {
    context.coordinator.action = action

    DispatchQueue.main.async {
      context.coordinator.install(from: uiView)
    }
  }

  static func dismantleUIView(_ uiView: UIView, coordinator: TwoFingerTapGestureCoordinator) {
    coordinator.removeRecognizer()
  }
}

final class TwoFingerTapGestureCoordinator: NSObject, UIGestureRecognizerDelegate {
  var action: () -> Void
  private weak var recognizer: UITapGestureRecognizer?

  init(action: @escaping () -> Void) {
    self.action = action
  }

  func install(from view: UIView) {
    guard let window = view.window else { return }

    if recognizer?.view === window { return }

    removeRecognizer()

    let recognizer = UITapGestureRecognizer(target: self, action: #selector(handleTap))
    recognizer.numberOfTouchesRequired = 2
    recognizer.numberOfTapsRequired = 1
    recognizer.cancelsTouchesInView = false
    recognizer.delaysTouchesBegan = false
    recognizer.delaysTouchesEnded = false
    recognizer.delegate = self

    window.addGestureRecognizer(recognizer)
    self.recognizer = recognizer
  }

  func removeRecognizer() {
    guard let currentRecognizer = recognizer else { return }
    currentRecognizer.view?.removeGestureRecognizer(currentRecognizer)
    recognizer = nil
  }

  @objc private func handleTap(_ recognizer: UITapGestureRecognizer) {
    guard recognizer.state == .recognized else { return }
    action()
  }

  func gestureRecognizer(
    _ gestureRecognizer: UIGestureRecognizer,
    shouldRecognizeSimultaneouslyWith otherGestureRecognizer: UIGestureRecognizer
  ) -> Bool {
    true
  }
}
