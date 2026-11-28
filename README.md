# KeyboardDoneKit

Adds a **Done** button above the iOS keyboard, for both SwiftUI and UIKit text fields.

Number pads (`.numberPad`, `.decimalPad`) have no return key, so without a Done button the keyboard can stay on screen and cover the rest of the view. KeyboardDoneKit adds the button with one line of code.

## Requirements

- iOS 15+
- Swift 6.2 / Xcode 26+

## Installation

### Xcode

1. **File → Add Package Dependencies…**
2. Enter `https://github.com/zezethu-dlanga/KeyboardDoneKit.git`
3. Add the **KeyboardDoneKit** library to your app target.

To use a copy on your Mac instead, choose **Add Local…** and select the `KeyboardDoneKit` folder.

### Package.swift

```swift
dependencies: [
    .package(url: "https://github.com/zezethu-dlanga/KeyboardDoneKit.git", branch: "main")
],
targets: [
    .target(name: "YourTarget", dependencies: ["KeyboardDoneKit"])
]
```

## Usage

```swift
import KeyboardDoneKit
```

### SwiftUI

Apply `.keyboardDoneButton()` once to the container, such as a `Form`. Don't apply it to each field, or SwiftUI shows one Done button per field.

```swift
struct AmountView: View {
    @State private var amount = ""
    @FocusState private var isFocused: Bool

    var body: some View {
        Form {
            TextField("0.00", text: $amount)
                .keyboardType(.decimalPad)
                .focused($isFocused)
        }
        .keyboardDoneButton { isFocused = false }
    }
}
```

With no action, Done simply dismisses the keyboard:

```swift
.keyboardDoneButton()
```

You can also change the button title:

```swift
.keyboardDoneButton("Close") { isFocused = false }
```

### UIKit: a single field

```swift
amountField.addDoneButton()   // UITextField
notesView.addDoneButton()     // UITextView
```

To run your own code when Done is tapped:

```swift
amountField.addDoneButton(target: self, action: #selector(amountDone))
```

### UIKit: every field in the app

Turn it on once, for example in `application(_:didFinishLaunchingWithOptions:)`:

```swift
KeyboardDoneManager.shared.isEnabled = true

// Optional: dismiss the keyboard when the user taps outside a text field
KeyboardDoneManager.shared.resignOnTouchOutside = true
```

Fields that already have an `inputAccessoryView` are left alone, including SwiftUI fields that use `.keyboardDoneButton()`.

### Other helpers

```swift
// Dismiss whichever keyboard is currently showing
UIResponder.resignCurrentFirstResponder()

// Use the toolbar directly as an input accessory view
textField.inputAccessoryView = KeyboardDoneToolbar()
```

## API

| API | Works with | What it does |
| --- | --- | --- |
| `View.keyboardDoneButton(_:action:)` | SwiftUI | Adds a Done button to the keyboard toolbar |
| `UITextField.addDoneButton(target:action:)` | UIKit | Adds a Done toolbar to one text field |
| `UITextView.addDoneButton(target:action:)` | UIKit | Adds a Done toolbar to one text view |
| `KeyboardDoneManager.shared.isEnabled` | UIKit | Adds a Done toolbar to every text field and text view |
| `KeyboardDoneManager.shared.resignOnTouchOutside` | UIKit | Dismisses the keyboard when the user taps outside a field |
| `KeyboardDoneToolbar` | UIKit | The toolbar with the Done button |
| `UIResponder.resignCurrentFirstResponder()` | Both | Dismisses the current keyboard |

## Author

Zezethu Dlanga
