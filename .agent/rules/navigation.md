---
trigger: always_on
---

# Navigation Standard

## Global Priority
To ensure consistency and support critical Web functionalities (Deep Linking, Clean URLs), the project follows these guidelines:

### 1. Main Router: GoRouter
- **Mandatory Use**: All top-level and standard nested navigation must use `GoRouter`.
- **Configuration**: Centralized in `lib/router.dart` (or equivalent routing module).
- **Advantages**: Native handling of web URLs, state-based redirects (auth), and support for typed parameters.

### 2. Complex Flows: Flow Builder
- **Optional/Recommended Use**: For cases where navigation strictly depends on a linear or complex state (e.g., Wizards, Onboarding, Checkout Processes).
- **Integration**: It must be mounted as a page/widget within a `GoRouter` route.
- **Benefit**: Decouples "steps" logic from the global router, allowing local flow history management.

### Integration Example

```dart
// flow_builder handles the internal state of the Wizard
final wizardRoute = GoRoute(
  path: '/wizard',
  builder: (context, state) => FlowBuilder<WizardState>(
    state: context.watch<WizardStateProvider>(),
    onGeneratePages: (wizardState, pages) {
      // Returns page list based on state
    },
  ),
);
```
