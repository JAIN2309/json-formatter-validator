# 🌐 JSON Formatter & Validator

JSON Formatter & Validator is a production-grade, highly polished, and responsive developer utility built using **Flutter (Material 3)**. The application adopts a clean separation of concerns architectural model (Models, Services, Widgets, Screens) to validate, clean, format, and minify JSON inputs.

### 🌐 [Live Demo Web App](https://jain2309.github.io/json-formatter-validator/) | 📂 [GitHub Repository](https://github.com/JAIN2309/json-formatter-validator)

---

## 🌟 Key Features

- **Responsive Viewport Layouts**:
  - **Large Screens (> 800px)**: A dual split-pane editor view displaying raw input on the left and the formatted/minified output on the right for instant side-by-side comparison.
  - **Small Screens (< 800px)**: Stacks input and output panels vertically to optimize viewport spaces on mobile devices.
- **Monospace Code Editors**: Custom input and output cards featuring typography designed specifically for code blocks (`Courier` / `monospace`) and scrolling properties.
- **Precise Error Reporting**: Catches formatting exceptions, parses source text offsets, and outputs exact **Line Number** and **Column Number** indicators next to raw syntax error alerts.
- **Top Control Deck**:
  - **Format Dropdown**: Select between standard 2-space or 4-space indents.
  - **Minify**: Compacts JSON keys and values into a single line.
  - **Clear**: Disposes active values and alerts.
  - **Sample JSON**: Inject clean testing blocks to examine features instantly.
  - **Copy Output**: Copies output variables to the clipboard accompanied by glowing floating SnackBars.

---

## 🏗️ Architectural Blueprint

```
json_formatter_validator_app/
├── lib/
│   ├── main.dart                  # App initialization & setup
│   ├── theme/
│   │   └── app_theme.dart         # Monospace font styling & dark presets
│   ├── models/
│   │   └── json_parse_result.dart # Model encapsulating validation details
│   ├── services/
│   │   └── json_service.dart      # Formatting, minifying, & offset-line math parser
│   ├── screens/
│   │   └── json_editor_screen.dart# Responsive screen rendering dual/stacked panes
│   └── widgets/
│       ├── json_toolbar.dart      # Dropdowns, loaders, copy, and clear buttons
│       └── status_banner.dart     # Neon success banners or red compile alerts
```

---

## 💻 Developer Guide

### Prerequisites
- Install **Flutter SDK** (recommended: stable channel, version 3.20 or newer).

### 1. Installation
Clone the repository and fetch dependencies:
```bash
git clone https://github.com/JAIN2309/json-formatter-validator.git
cd json-formatter-validator
flutter pub get
```

### 2. Local Execution
Run the web application locally on Chrome:
```bash
flutter run -d chrome
```

### 3. Static Code Analysis
Run analyses to ensure zero warning and lints:
```bash
flutter analyze
```

### 4. Automated Tests
Verify editor components, banner alerts, and formatter layouts:
```bash
flutter test
```

---

## 📬 Connect

[![GitHub](https://img.shields.io/badge/github-%23121011.svg?style=for-the-badge&logo=github&logoColor=white)](https://github.com/JAIN2309) [![Email](https://img.shields.io/badge/email-%23D14836.svg?style=for-the-badge&logo=gmail&logoColor=white)](mailto:krishjain641@gmail.com)

**Open to freelance, collaborations & internships!**

---

Built with ❤️ and Flutter.
