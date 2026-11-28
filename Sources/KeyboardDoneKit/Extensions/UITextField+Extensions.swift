//
//  UITextField+Extensions.swift
//  KeyboardDoneKit
//
//  Created by Zezethu Dlanga on 2026/11/17.
//
import UIKit

public extension UITextField {
    /// Adds a Done toolbar above the keyboard. With no arguments, Done dismisses the keyboard.
    func addDoneButton(target: AnyObject? = nil, action: Selector = #selector(UIResponder.resignFirstResponder)) {
        inputAccessoryView = KeyboardDoneToolbar(target: target ?? self, action: action)
    }
}

public extension UITextView {
    /// Adds a Done toolbar above the keyboard. With no arguments, Done dismisses the keyboard.
    func addDoneButton(target: AnyObject? = nil, action: Selector = #selector(UIResponder.resignFirstResponder)) {
        inputAccessoryView = KeyboardDoneToolbar(target: target ?? self, action: action)
    }
}
