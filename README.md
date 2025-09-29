# SwiftUI Custom Navigation with Swipe-Back Gesture

A comprehensive SwiftUI demo project demonstrating how to implement **custom back buttons** while preserving the native **swipe-back gesture** functionality. This solves one of the most common challenges in SwiftUI navigation!

![Swift](https://img.shields.io/badge/Swift-5.9-orange.svg)
![Platform](https://img.shields.io/badge/Platform-iOS%2015.0+-lightgrey.svg)
![SwiftUI](https://img.shields.io/badge/SwiftUI-4.0-blue.svg)
![License](https://img.shields.io/badge/License-MIT-green.svg)

## 🎯 Problem Statement

When you hide the default back button in SwiftUI using `.navigationBarBackButtonHidden(true)` and add a custom back button, the swipe-back gesture from the left edge stops working. This project provides a complete solution to this problem.

## ✨ Features

- ✅ **4 Custom Back Button Styles** (Default, Rounded, Minimal, Icon-Only)
- ✅ **Working Swipe-Back Gesture** with custom navigation
- ✅ **Easy-to-Use Modifier** for quick implementation
- ✅ **Multiple Navigation Examples** (Detail views, Profile, Settings, Gallery)
- ✅ **Reusable Components** ready for production
- ✅ **Clean Architecture** with separation of concerns

## 📱 Screenshots

The demo includes four different back button styles:

1. **Default Style** - Classic iOS chevron with text
2. **Rounded Style** - Gradient background with rounded corners
3. **Minimal Style** - Clean chevron-only design
4. **Icon Only** - Circle icon with arrow

## 🚀 Quick Start

### Prerequisites

- Xcode 14.0+
- iOS 15.0+
- Swift 5.9+

### Installation

1. Clone the repository:
```bash
git clone https://github.com/akashkottil/swipeback-gesture-in-custom-navbar-swiftUI.git
```

2. Open the project in Xcode:
```bash
cd swipeback-gesture-in-custom-navbar-swiftUI
open NavigationDemo.xcodeproj
```

3. Build and run the project (⌘ + R)

## 💡 How to Implement in Your Project

### Step 1: Copy the Required Components

Copy these key components to your project:

1. **BackButtonStyle Enum** - Defines available button styles
2. **Custom Back Button Views** - Individual button designs
3. **CustomBackButtonModifier** - Core modifier that applies the button
4. **enableSwipeBack() Extension** - Enables the swipe gesture

### Step 2: Use the Custom Back Button

In any view where you want a custom back button:

```swift
import SwiftUI

struct YourView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        // Your view content
        Text("Your Content Here")
            .customBackButton(style: .rounded) {
                dismiss()
            }
            .onAppear {
                enableSwipeBack()
            }
    }
}
```

### Step 3: Choose Your Button Style

Select from the available styles:

```swift
.customBackButton(style: .default) { dismiss() }    // Classic iOS style
.customBackButton(style: .rounded) { dismiss() }    // Gradient rounded
.customBackButton(style: .minimal) { dismiss() }    // Chevron only
.customBackButton(style: .icon) { dismiss() }       // Icon only
```

## 🔧 Core Implementation Details

### The Magic Behind the Swipe Gesture

The key to making swipe-back work with custom buttons is this combination:

```swift
// 1. Enable the gesture recognizer
navigationController.interactivePopGestureRecognizer?.isEnabled = true

// 2. Remove the delegate to prevent blocking
navigationController.interactivePopGestureRecognizer?.delegate = nil
```

### The Custom Button Modifier

```swift
extension View {
    func customBackButton(style: BackButtonStyle, action: @escaping () -> Void) -> some View {
        modifier(CustomBackButtonModifier(style: style, action: action))
    }
}
```

This modifier:
- Hides the default back button
- Adds your custom button to the toolbar
- Maintains proper navigation behavior

## 🎨 Creating Your Own Custom Style

Add a new back button style in 3 easy steps:

### 1. Add to the Enum

```swift
enum BackButtonStyle: String, CaseIterable {
    case `default` = "Default"
    case rounded = "Rounded"
    case minimal = "Minimal"
    case icon = "Icon Only"
    case myCustom = "My Custom Style"  // Add your style
}
```

### 2. Create Your Button View

```swift
struct MyCustomBackButton: View {
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 5) {
                Image(systemName: "arrow.backward.circle.fill")
                    .font(.system(size: 20))
                Text("Go Back")
                    .font(.system(size: 16, weight: .semibold))
            }
            .foregroundColor(.white)
            .padding(.horizontal, 15)
            .padding(.vertical, 8)
            .background(Color.red)
            .cornerRadius(25)
            .shadow(radius: 5)
        }
    }
}
```

### 3. Add to the Modifier

```swift
private var backButton: some View {
    switch style {
    case .default:
        DefaultBackButton(action: action)
    case .rounded:
        RoundedBackButton(action: action)
    case .minimal:
        MinimalBackButton(action: action)
    case .icon:
        IconOnlyBackButton(action: action)
    case .myCustom:
        MyCustomBackButton(action: action)  // Add your case
    }
}
```

## 📚 Project Structure You Need To Follow(optional but recommended for clean and neat project)

"Currently i'm not following this project structure, This is a Demo purpose project to for implementing the both swipe back gesture and custom button navigation both together in a swiftUI Project.
If your are working on a production level application. You may consider the following project structure for better organizing 📝"

```
NavigationDemo/
├── App/
│   └── NavigationDemoApp.swift          # App entry point
├── Views/
│   ├── HomeView.swift                   # Main navigation hub
│   ├── DetailView.swift                 # Detail screen example
│   ├── ProfileView.swift                # Profile screen
│   ├── SettingsView.swift               # Settings screen
│   └── GalleryView.swift                # Gallery example
├── Components/
│   ├── BackButtons/
│   │   ├── DefaultBackButton.swift      # Default style
│   │   ├── RoundedBackButton.swift      # Rounded style
│   │   ├── MinimalBackButton.swift      # Minimal style
│   │   └── IconOnlyBackButton.swift     # Icon style
│   └── SupportingViews/
│       ├── NavigationButton.swift       # Navigation helper
│       ├── ProfileRow.swift             # Profile row component
│       └── SettingToggleRow.swift       # Settings toggle
├── Models/
│   └── BackButtonStyle.swift            # Button style enum
└── Extensions/
    ├── CustomBackButtonModifier.swift   # Core modifier
    └── SwipeBackExtension.swift         # Gesture enabler
```

## ⚠️ Common Issues & Solutions

### Issue 1: Swipe gesture not working

**Solution:** Make sure you call `enableSwipeBack()` in `.onAppear`:
```swift
.onAppear {
    enableSwipeBack()
}
```

### Issue 2: Custom button appears but doesn't dismiss

**Solution:** Ensure you're using `@Environment(\.dismiss)`:
```swift
@Environment(\.dismiss) private var dismiss
```

### Issue 3: Button style not changing

**Solution:** Check that your style case is added to the switch statement in `CustomBackButtonModifier`.

## 🤝 Contributing

Contributions are welcome! Here's how you can help:

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 Best Practices

1. **Always use `@Environment(\.dismiss)`** instead of manual pop operations
2. **Call `enableSwipeBack()` in `.onAppear`** for each view with custom back button
3. **Keep button designs consistent** across your app
4. **Test on actual devices** to ensure gesture works properly
5. **Use `.navigationBarTitleDisplayMode(.inline)`** for better compatibility

## 🔗 Useful Resources

- [Apple SwiftUI Documentation](https://developer.apple.com/documentation/swiftui/)
- [SwiftUI Navigation Stack](https://developer.apple.com/documentation/swiftui/navigationstack)
- [Human Interface Guidelines - Navigation](https://developer.apple.com/design/human-interface-guidelines/navigation)

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👨‍💻 Author

**Akash Kottil**

- GitHub: [@akashkottil](https://github.com/akashkottil)
- Repository: [swipeback-gesture-in-custom-navbar-swiftUI](https://github.com/akashkottil/swipeback-gesture-in-custom-navbar-swiftUI)

## 🌟 Show Your Support

If this project helped you, please consider giving it a ⭐️!

## 📧 Contact

Have questions or suggestions? Feel free to open an issue or reach out!

---

**Made with ❤️ for the SwiftUI community**
