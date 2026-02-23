---
trigger: always_on
---

# Flutter Web Guidelines

This project is optimized for **Web**. The agent must follow these additional rules:

## 🌐 Web-First Considerations
1. **Do not use `dart:io`**: Avoid importing `dart:io` (File, Platform) in shared code. Use `universal_html` or `kIsWeb` checks if strictly necessary.
2. **Navigation**: Use **GoRouter** (or a similar configuration) to support Deep Linking and clean URLs in the browser.
3. **Responsive Design**:
   - Every component must be *responsive*.
   - Use `LayoutBuilder` or predefined breakpoints in `core_ui`.
   - Remember that the user can resize the window at any time.

## 📦 Web Dependencies
- Ensure that added packages have official **Web** support.
- Prefer `shared_preferences` or `hive` (limited) / `drift` (WebAssembly) for persistence.

## 🚀 Web Deployment
- The production build is generated with:
  ```bash
  flutter build web --release
  ```
- (Configure `--wasm` only if the environment supports it, otherwise use default html/canvas kit).
