# MultiFeature

Three features (`FeatureHome`, `FeatureProfile`, `FeatureSettings`) on top of shared modules (`Domain`, `DesignSystem`, `Networking`, `Core`). Each module is its own Tuist project under `Projects/`, which is the layout where Xcope has to infer cross-project dependencies from linked frameworks. Tests run through the generated `MultiFeature-Workspace` scheme, with no test plan.

```text
App → FeatureHome     → Domain, DesignSystem
    → FeatureProfile  → Domain, DesignSystem, Networking
    → FeatureSettings → DesignSystem
Domain, DesignSystem, Networking → Core
```

A change in one feature never runs another feature's tests; a change in a shared module runs every feature that uses it.

```bash
# from the repository root
swift build -c release
echo Projects/Networking/Sources/Networking.swift | .build/release/xcope \
  --root Examples/MultiFeature --base HEAD --scheme MultiFeature-Workspace --changed-files - --dry-run
```

The generated projects and workspace are committed so the example works without Tuist. After editing a `Project.swift`, run `tuist generate --no-open` here.
