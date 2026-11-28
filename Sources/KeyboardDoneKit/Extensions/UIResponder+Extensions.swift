//
//  UIResponder+Extensions.swift
//  KeyboardDoneKit
//
//  Created by Zezethu Dlanga on 2026/11/17.
//

import UIKit

public extension UIResponder {
    /// Dismisses the keyboard for whichever text field or text view is being edited.
    static func resignCurrentFirstResponder() {
        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
}
