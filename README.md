# Nebula iOS App

<p align="center">
  <img src="art/screenshot-launch.png" alt="Nebula Launch Screen" width="200"/>
</p>

## About Nebula

Nebula is a mobile application designed to help users verify the credibility of news articles and text content. In an era of widespread misinformation, Nebula empowers users to make informed decisions by providing tools to check the reliability of information they encounter online.

The app offers an intuitive interface for submitting text for analysis, managing verification requests, and accessing educational resources about identifying misinformation.

## Screenshots

<p align="center">
  <img src="art/screenshot-onboarding.png" alt="Onboarding" height="400"/>
  <img src="art/screenshot-dashboard-empty.png" alt="Dashboard" height="400"/>
  <img src="art/screenshot-dashboard-checks.png" alt="Verified Texts" height="400"/>
  <img src="art/screenshot-result-neutral.png" alt="Neutral Result" height="400"/>
  <img src="art/screenshot-tutorial.png" alt="Tutorial" height="400"/>
</p>

## Features

- **Text Verification**: Submit text content for credibility analysis
- **Image Analysis**: Upload screenshots containing text for verification
- **Dashboard**: View and manage all your verification requests
- **Detailed Results**: Access comprehensive analysis results with confidence scores
- **Educational Resources**: Learn how to identify fake news and misinformation
- **Fact-Checking Tools**: Access curated list of international fact-checking organizations
- **Tutorial**: Interactive onboarding to guide new users
- **Settings**: Customize app behavior and manage preferences
- **Offline Support**: View previously checked content without internet connection

## Technology Stack

### Core Technologies

- **Language**: Swift 5.9+
- **UI Framework**: SwiftUI
- **Minimum iOS**: iOS 17.6
- **Build System**: Xcode 15 or higher

### Key Libraries

- **Navigation**: Custom Router-based navigation with SwiftUI
- **Dependency Injection**: Factory
- **Image Loading & Animations**: Lottie
- **Networking**: Shared module (Nebula-shared KMP)
- **Error Tracking**: Sentry iOS SDK
- **Coroutines**: KMP-NativeCoroutines (Async, Combine, Core)
- **Safe Symbols**: SFSafeSymbols

### Architecture

- **Pattern**: MVVM (Model-View-ViewModel)
- **State Management**: SwiftUI State with ObservableObject
- **Navigation**: Custom type-safe routing system
- **Modular Design**: Shared business logic via Git submodule

## Prerequisites

Before you begin, ensure you have the following installed:

- **Xcode**: 15.0 or newer
- **JDK**: Java 17 or higher
- **Git**: For cloning the repository and managing submodules
- **iOS SDK**: iOS 17.6+

## Setup & Installation

### 1. Clone the Repository

```bash
git clone https://github.com/nanogiants/nebula-ios.git
cd nebula-ios
```

### 2. Initialize Submodules

This project uses a shared module as a Git submodule. Initialize it with:

```bash
git submodule init
git submodule update --recursive
```

Alternatively, clone with submodules in one step:

```bash
git clone --recursive https://github.com/nanogiants/nebula-ios.git
```

### 3. Open in Xcode

1. Launch Xcode
2. Select **File → Open**
3. Navigate to the cloned repository directory
4. Open `Nebula.xcodeproj`
5. Wait for Swift Package Manager to resolve dependencies

### 4. Configure Build Variants (Optional)

The project includes multiple build configurations:

- **Debug**: Development build with debug features (default)
  - Bundle ID: `de.nanogiants.nebula.dev`
  - Suitable for testing and development
- **Development**: Ad hoc signed for internal testing
- **Staging**: Pre-production environment
- **Production**: Production-ready build
  - Bundle ID: `de.nanogiants.nebula`
  - Optimized for App Store release

Select your preferred configuration via **Product → Scheme → Edit Scheme** in Xcode.

## Build & Run

### Run on Simulator/Device

1. Connect an iOS device or start a simulator
2. Select the **Nebula** scheme (default)
3. Click the **Run** button (▶️) or press `Cmd + R`
4. Select your target device
5. Wait for the app to build and install

### Build for Testing

Generate a debug build:

```bash
xcodebuild -project Nebula.xcodeproj -scheme Nebula -configuration Debug build
```

### Build Release

For production builds (requires signing configuration):

```bash
xcodebuild -project Nebula.xcodeproj -scheme Nebula -configuration Production archive
```

**Note**: Release builds require signing configuration with valid provisioning profiles and certificates.

## Project Structure

```
unisiegen-nebula-app-ios/
├── Nebula.xcodeproj/             # Xcode project
├── Nebula/                       # Main application target
│   ├── NebulaApp.swift          # App entry point
│   ├── Common/
│   │   ├── Constants.swift      # App constants
│   │   ├── DependencyInjection/ # Factory-based DI
│   │   ├── Routing/             # Navigation system
│   │   ├── DeeplinkHandler/     # Deep linking
│   │   ├── Extensions/          # Swift extensions
│   │   └── UI/                  # Reusable components
│   ├── Scenes/                  # Feature screens
│   │   ├── Onboarding/          # Onboarding flow
│   │   ├── MainView/            # Main container
│   │   │   ├── HomeView/        # Dashboard
│   │   │   ├── ChecksHistory/   # Verification history
│   │   │   └── Settings/        # App settings
│   │   └── Article/             # Educational content
│   └── Resources/               # Assets and localization
├── NebulaShareExtension/        # Share extension target
├── NebulaTests/                 # Unit tests
├── Nebula-shared/               # Shared business logic submodule
├── art/                         # Screenshots and promotional images
├── .swiftlint.yml              # SwiftLint configuration
└── Dangerfile.swift            # CI/CD configuration
```

## Development

### Code Style

This project uses **SwiftLint** for static code analysis and formatting. The configuration is located in:

```
.swiftlint.yml
```

Run SwiftLint:

```bash
swiftlint
```

### Version Management

- **Version Number**: Auto-managed in Xcode project settings
- **Version Name**: Defaults to `0.1.0` (configurable in build settings)

Current version can be checked in `Nebula.xcodeproj` build settings.

### Adding Dependencies

Dependencies are managed via Swift Package Manager (SPM):

1. Open Xcode
2. Go to **File → Add Package Dependencies**
3. Enter the package repository URL
4. Select version requirements
5. Add to the **Nebula** target

### Shared Module Updates

To update the shared submodule:

```bash
cd Nebula-shared
git pull origin main
cd ..
git add Nebula-shared
git commit -m "Update shared module"
```

## Testing

### Run Unit Tests

```bash
xcodebuild test -project Nebula.xcodeproj -scheme Nebula -destination 'platform=iOS Simulator,name=iPhone 15'
```

### Run Tests in Xcode

Press `Cmd + U` or select **Product → Test**

### Test Coverage

Generate coverage reports:

```bash
xcodebuild test -project Nebula.xcodeproj -scheme Nebula -enableCodeCoverage YES
```

Reports will be available in Xcode's Report Navigator.

## Contributing

Contributions are welcome! Please follow these guidelines:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Make your changes
4. Run code analysis (`swiftlint`)
5. Commit your changes (`git commit -m 'Add amazing feature'`)
6. Push to the branch (`git push origin feature/amazing-feature`)
7. Open a Pull Request

### Commit Message Convention

- `feat:` New feature
- `fix:` Bug fix
- `docs:` Documentation changes
- `style:` Code style changes (formatting, etc.)
- `refactor:` Code refactoring
- `test:` Adding or updating tests
- `chore:` Maintenance tasks

## License

```
MIT License Copyright (c) 2022-2026 NanoGiants GmbH

Permission is hereby granted, free
of charge, to any person obtaining a copy of this software and associated
documentation files (the "Software"), to deal in the Software without
restriction, including without limitation the rights to use, copy, modify, merge,
publish, distribute, sublicense, and/or sell copies of the Software, and to
permit persons to whom the Software is furnished to do so, subject to the
following conditions:

The above copyright notice and this permission notice
(including the next paragraph) shall be included in all copies or substantial
portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF
ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO
EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR
OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING
FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
THE SOFTWARE.
```

---

**Note**: This is an iOS-only implementation. For the Android version, please refer to the separate Android repository.
