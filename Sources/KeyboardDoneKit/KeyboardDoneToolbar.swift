//
//  KeyboardDoneToolbar.swift
//  KeyboardDoneKit
//
//  Created by Zezethu Dlanga on 2026/11/08.
//

import UIKit

/// A toolbar with a single Done button on the right, for use as a keyboard's `inputAccessoryView`.
///
/// By default the Done button has no target and sends `resignFirstResponder` up the
/// responder chain, so it dismisses whichever text field or text view is being edited.
public final class KeyboardDoneToolbar: UIToolbar {

    public let doneButton: UIBarButtonItem

    public init(target: AnyObject? = nil, action: Selector = #selector(UIResponder.resignFirstResponder)) {
        doneButton = UIBarButtonItem(barButtonSystemItem: .done, target: target, action: action)

        super.init(frame: CGRect(x: 0, y: 0, width: 320, height: 44))
        let spacer = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)

        items = [spacer, doneButton]
        sizeToFit()
    }

    public override convenience init(frame: CGRect) {
        self.init()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) not supported")
    }
}
