//
//  KeyboardDoneManager.swift
//  KeyboardDoneKit
//
//  Created by Zezethu Dlanga on 2026/11/08.
//

import UIKit

/// App-wide switch for adding a Done button to every UIKit text field and text view.
///
/// ```swift
/// KeyboardDoneManager.shared.isEnabled = true
/// KeyboardDoneManager.shared.resignOnTouchOutside = true
/// ```
///
/// Fields that already have an `inputAccessoryView` (including SwiftUI fields using
/// `.keyboardDoneButton()`) are left alone.
@MainActor
public final class KeyboardDoneManager: NSObject {
    public static let shared = KeyboardDoneManager()
    private override init() {}

    // Attach Done toolbar to every text field when it is a first responder
    public var isEnabled: Bool = false {
        didSet {
            guard isEnabled != oldValue else { return }
            isEnabled ? startObserving() : stopObserving()
        }
    }

    // Dismiss the keyboard when the user taps outside any textfield
    public var resignOnTouchOutside: Bool = false {
        didSet {
            guard resignOnTouchOutside != oldValue else { return }
            resignOnTouchOutside ? installTapDismissal() : removeTapDismissal()
        }
    }

    private var tapGestures: [UITapGestureRecognizer] = []

    private func startObserving() {
        let center = NotificationCenter.default
        center.addObserver(self, selector: #selector(textDidBeginEditing(_:)), name: UITextField.textDidBeginEditingNotification, object: nil)
        center.addObserver(self, selector: #selector(textDidBeginEditing(_:)), name: UITextView.textDidBeginEditingNotification, object: nil)
    }

    private func stopObserving() {
        let center = NotificationCenter.default
        center.removeObserver(self, name: UITextField.textDidBeginEditingNotification, object: nil)
        center.removeObserver(self, name: UITextView.textDidBeginEditingNotification, object: nil)
    }

    @objc private func textDidBeginEditing(_ note: Notification) {
        if let textField = note.object as? UITextField, textField.inputAccessoryView == nil {
            textField.inputAccessoryView = KeyboardDoneToolbar()
            textField.reloadInputViews()
        } else if let textView = note.object as? UITextView, textView.inputAccessoryView == nil {
            textView.inputAccessoryView = KeyboardDoneToolbar()
            textView.reloadInputViews()
        }
    }

    private func installTapDismissal() {
        NotificationCenter.default.addObserver(self, selector: #selector(addTapGestureToKeyWindow), name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(removeTapGestures), name: UIResponder.keyboardWillHideNotification, object: nil)
    }

    private func removeTapDismissal() {
        NotificationCenter.default.removeObserver(self, name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.removeObserver(self, name: UIResponder.keyboardWillHideNotification, object: nil)
        removeTapGestures()
    }

    @objc private func addTapGestureToKeyWindow() {
        guard tapGestures.isEmpty,
              let window = UIApplication.shared.connectedScenes
                .compactMap({ $0 as? UIWindowScene })
                .flatMap({ $0.windows })
                .first(where: { $0.isKeyWindow }) else { return }

        let tap = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        // Let the tap still reach buttons and other controls underneath
        tap.cancelsTouchesInView = false
        window.addGestureRecognizer(tap)
        tapGestures.append(tap)
    }

    @objc private func removeTapGestures() {
        tapGestures.forEach { $0.view?.removeGestureRecognizer($0) }
        tapGestures.removeAll()
    }

    @objc private func dismissKeyboard() {
        UIResponder.resignCurrentFirstResponder()
    }
}
