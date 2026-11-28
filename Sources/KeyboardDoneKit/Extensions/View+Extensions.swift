//
//  View+Extensions.swift
//  KeyboardDoneKit
//
//  Created by Zezethu Dlanga on 2026/11/18.
//

import SwiftUI
import UIKit

public extension View {

    /// Adds a Done button to the bar above the keyboard for SwiftUI `TextField` and `TextEditor`.
    ///
    /// Apply it once to the container (e.g. the `Form` or `NavigationStack` content), not to
    /// each field, or SwiftUI shows one Done button per field.
    ///
    /// - Parameter action: Runs when Done is tapped, e.g. `{ focusedField = nil }`.
    ///   When `nil`, the current keyboard is dismissed.
    func keyboardDoneButton(_ title: LocalizedStringKey = "Done", action: (() -> Void)? = nil) -> some View {
        toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                Spacer()
                Button {
                    if let action {
                        action()
                    } else {
                        UIResponder.resignCurrentFirstResponder()
                    }
                } label: {
                    Text(title)
                        .font(.body.weight(.semibold))
                }
            }
        }
    }
}
