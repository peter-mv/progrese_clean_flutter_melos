# Design System & UI Guidelines

This file is the **source of truth** for visual design. The agent will consult this document before creating any interface to ensure consistency.

## 📍 Code Location
All design components must reside in the package: `packages/core_ui`.

## 🎨 Color Palette (Theme)
Define semantic colors here that the agent should use (avoid hardcoding Hex codes in widgets, use `Theme.of(context)`).

- **Primary:** `BrandColor.primary` (Define color here, e.g.: Blue #0052CC)
- **Secondary:** ...
- **Background:** ...
- **Error:** ...

## 🔤 Typography (TextStyles)
Use the predefined styles in the `TextTheme`. 
Instructions for the agent: "Never use `TextStyle(fontSize: 20)`, use `AppTextStyles.h1` or `Theme.of(context).textTheme.headlineLarge`".

- **H1 / Headline Large:** ...
- **Body / Body Medium:** ...
- **Caption / Label Small:** ...

## 🧩 Global Components
List here the widgets that the agent **MUST PREFER** over native Flutter widgets.

### Buttons
- **PrimaryAction:** Use `AppPrimaryButton` (in `packages/core_ui/lib/src/widgets/buttons.dart`).
- **SecondaryAction:** Use `AppOutlinedButton`.

### Inputs
- **TextFields:** Use `AppTextField` with integrated validation.

### Layouts
- **PageContainer:** Standard wrapper for all screens with safe Padding and SafeArea.
- **Loading:** Use `AppLoadingIndicator` (not raw `CircularProgressIndicator`).

---
*Note for the Developer: Keep this file updated. If you create a new "Standard" component, add it here so the agent knows it exists and uses it.*
