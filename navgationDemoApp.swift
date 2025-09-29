import SwiftUI

// MARK: - Main App Entry Point
@main
struct NavigationDemoApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

// MARK: - Root View
struct ContentView: View {
    var body: some View {
        NavigationStack {
            HomeView()
        }
    }
}

// MARK: - Home View
struct HomeView: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.blue.opacity(0.3), Color.purple.opacity(0.3)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 30) {
                Image(systemName: "house.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.blue)
                
                Text("Navigation Demo")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text("Custom Back Button Designs + Swipe Gesture!")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                
                VStack(spacing: 15) {
                    NavigationLink(destination: DetailView(itemNumber: 1, backButtonStyle: .default)) {
                        NavigationButton(
                            title: "Default Style",
                            icon: "arrow.right.circle.fill",
                            color: .blue
                        )
                    }
                    
                    NavigationLink(destination: ProfileView(backButtonStyle: .rounded)) {
                        NavigationButton(
                            title: "Rounded Style",
                            icon: "person.circle.fill",
                            color: .purple
                        )
                    }
                    
                    NavigationLink(destination: SettingsView(backButtonStyle: .minimal)) {
                        NavigationButton(
                            title: "Minimal Style",
                            icon: "gearshape.fill",
                            color: .orange
                        )
                    }
                    
                    NavigationLink(destination: GalleryView(backButtonStyle: .icon)) {
                        NavigationButton(
                            title: "Icon Only Style",
                            icon: "photo.fill",
                            color: .green
                        )
                    }
                }
            }
        }
        .navigationTitle("Home")
    }
}

// MARK: - Detail View
struct DetailView: View {
    let itemNumber: Int
    let backButtonStyle: BackButtonStyle
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.green.opacity(0.3), Color.blue.opacity(0.3)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 30) {
                Image(systemName: "doc.text.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.green)
                
                Text("Detail View #\(itemNumber)")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text("Back Button: \(backButtonStyle.rawValue)")
                    .font(.title3)
                    .foregroundColor(.secondary)
                
                Text("Try swiping from the left edge!")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .padding(.horizontal)
                
                if itemNumber < 3 {
                    NavigationLink(destination: DetailView(itemNumber: itemNumber + 1, backButtonStyle: backButtonStyle)) {
                        HStack {
                            Image(systemName: "arrow.right.circle.fill")
                            Text("Next Detail (\(itemNumber + 1))")
                        }
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.green)
                        .cornerRadius(12)
                    }
                }
            }
        }
        .customBackButton(style: backButtonStyle) {
            dismiss()
        }
        .onAppear {
            enableSwipeBack()
        }
    }
}

// MARK: - Profile View
struct ProfileView: View {
    let backButtonStyle: BackButtonStyle
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.purple.opacity(0.3), Color.pink.opacity(0.3)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 30) {
                Image(systemName: "person.crop.circle.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.purple)
                
                Text("User Profile")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text("Back Button: \(backButtonStyle.rawValue)")
                    .font(.title3)
                    .foregroundColor(.secondary)
                
                VStack(alignment: .leading, spacing: 15) {
                    ProfileRow(icon: "envelope.fill", title: "Email", value: "user@example.com")
                    ProfileRow(icon: "phone.fill", title: "Phone", value: "+1 234 567 8900")
                    ProfileRow(icon: "location.fill", title: "Location", value: "San Francisco, CA")
                }
                .padding()
                .background(Color.white.opacity(0.9))
                .cornerRadius(12)
                .padding(.horizontal)
            }
        }
        .customBackButton(style: backButtonStyle) {
            dismiss()
        }
        .onAppear {
            enableSwipeBack()
        }
    }
}

// MARK: - Settings View
struct SettingsView: View {
    let backButtonStyle: BackButtonStyle
    @Environment(\.dismiss) private var dismiss
    @State private var notificationsEnabled = true
    @State private var darkModeEnabled = false
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.gray.opacity(0.3), Color.blue.opacity(0.2)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 30) {
                Image(systemName: "gearshape.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.gray)
                
                Text("Settings")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text("Back Button: \(backButtonStyle.rawValue)")
                    .font(.title3)
                    .foregroundColor(.secondary)
                
                VStack(spacing: 20) {
                    SettingToggleRow(
                        icon: "bell.fill",
                        title: "Notifications",
                        isOn: $notificationsEnabled
                    )
                    
                    SettingToggleRow(
                        icon: "moon.fill",
                        title: "Dark Mode",
                        isOn: $darkModeEnabled
                    )
                }
                .padding()
                .background(Color.white.opacity(0.9))
                .cornerRadius(12)
                .padding(.horizontal)
            }
        }
        .customBackButton(style: backButtonStyle) {
            dismiss()
        }
        .onAppear {
            enableSwipeBack()
        }
    }
}

// MARK: - Gallery View
struct GalleryView: View {
    let backButtonStyle: BackButtonStyle
    @Environment(\.dismiss) private var dismiss
    
    let images = ["photo", "photo.fill", "photo.circle", "photo.circle.fill", "camera", "camera.fill"]
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.green.opacity(0.3), Color.mint.opacity(0.3)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 30) {
                Image(systemName: "photo.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.green)
                
                Text("Gallery")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text("Back Button: \(backButtonStyle.rawValue)")
                    .font(.title3)
                    .foregroundColor(.secondary)
                
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())], spacing: 20) {
                    ForEach(images, id: \.self) { imageName in
                        Image(systemName: imageName)
                            .font(.system(size: 40))
                            .foregroundColor(.green)
                            .frame(width: 80, height: 80)
                            .background(Color.white.opacity(0.9))
                            .cornerRadius(12)
                    }
                }
                .padding(.horizontal)
            }
        }
        .customBackButton(style: backButtonStyle) {
            dismiss()
        }
        .onAppear {
            enableSwipeBack()
        }
    }
}

// MARK: - Back Button Styles Enum
enum BackButtonStyle: String, CaseIterable {
    case `default` = "Default"
    case rounded = "Rounded"
    case minimal = "Minimal"
    case icon = "Icon Only"
}

// MARK: - Custom Back Button Views
struct DefaultBackButton: View {
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 4) {
                Image(systemName: "chevron.left")
                    .font(.system(size: 17, weight: .semibold))
                Text("Back")
                    .font(.system(size: 17))
            }
            .foregroundColor(.blue)
        }
    }
}

struct RoundedBackButton: View {
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                Image(systemName: "arrow.left")
                    .font(.system(size: 14, weight: .bold))
                Text("Back")
                    .font(.system(size: 15, weight: .medium))
            }
            .foregroundColor(.white)
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(
                LinearGradient(
                    colors: [Color.blue, Color.purple],
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .cornerRadius(20)
        }
    }
}

struct MinimalBackButton: View {
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 2) {
                Image(systemName: "chevron.left")
                    .font(.system(size: 20, weight: .medium))
            }
            .foregroundColor(.primary)
        }
    }
}

struct IconOnlyBackButton: View {
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Image(systemName: "arrow.left.circle.fill")
                .font(.system(size: 28))
                .foregroundColor(.blue)
        }
    }
}

// MARK: - Custom Back Button Modifier
struct CustomBackButtonModifier: ViewModifier {
    let style: BackButtonStyle
    let action: () -> Void
    
    func body(content: Content) -> some View {
        content
            .navigationBarBackButtonHidden(true)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    backButton
                }
            }
            .navigationBarTitleDisplayMode(.inline)
    }
    
    @ViewBuilder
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
        }
    }
}

// MARK: - View Extension for Easy Usage
extension View {
    func customBackButton(style: BackButtonStyle, action: @escaping () -> Void) -> some View {
        modifier(CustomBackButtonModifier(style: style, action: action))
    }
}

// MARK: - Supporting Views
struct NavigationButton: View {
    let title: String
    let icon: String
    let color: Color
    
    var body: some View {
        HStack {
            Image(systemName: icon)
            Text(title)
        }
        .font(.headline)
        .foregroundColor(.white)
        .frame(maxWidth: .infinity)
        .padding()
        .background(color)
        .cornerRadius(12)
        .padding(.horizontal)
    }
}

struct ProfileRow: View {
    let icon: String
    let title: String
    let value: String
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(.purple)
                .frame(width: 30)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.caption)
                    .foregroundColor(.secondary)
                Text(value)
                    .font(.body)
            }
            
            Spacer()
        }
    }
}

struct SettingToggleRow: View {
    let icon: String
    let title: String
    @Binding var isOn: Bool
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(.gray)
                .frame(width: 30)
            
            Text(title)
                .font(.body)
            
            Spacer()
            
            Toggle("", isOn: $isOn)
                .labelsHidden()
        }
    }
}

// MARK: - Swipe Back Gesture Enabler
extension View {
    func enableSwipeBack() {
        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let window = windowScene.windows.first,
              let navigationController = window.rootViewController?.navigationController ?? findNavigationController(in: window.rootViewController) else {
            return
        }
        
        navigationController.interactivePopGestureRecognizer?.isEnabled = true
        navigationController.interactivePopGestureRecognizer?.delegate = nil
    }
    
    private func findNavigationController(in viewController: UIViewController?) -> UINavigationController? {
        guard let viewController = viewController else {
            return nil
        }
        
        if let navigationController = viewController as? UINavigationController {
            return navigationController
        }
        
        for child in viewController.children {
            if let found = findNavigationController(in: child) {
                return found
            }
        }
        
        return nil
    }
}
