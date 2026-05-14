# expo-brownfield `multipleFrameworks` reproduction

Minimal reproduction for: **`multipleFrameworks: true` mangle step produces empty `MANGLING_DEFINES`**.

## Structure

```
├── HostApp/      # Native iOS app with two buttons (Open App One / Open App Two)
├── app-one/      # Expo brownfield app #1 (targetName: AppOneRN)
└── app-two/      # Expo brownfield app #2 (targetName: AppTwoRN)
```

## Setup

### 1. Install and prebuild both Expo apps

```bash
cd app-one && pnpm install && npx expo prebuild --clean --platform ios
cd ../app-two && pnpm install && npx expo prebuild --clean --platform ios
```

Both apps have `multipleFrameworks: true` in their `app.json`.

### 2. Verify the bug

After prebuild (which runs `pod install`), check the mangle xcconfig:

```bash
cat "app-one/ios/Pods/Target Support Files/expo-brownfield-mangle.xcconfig"
```

**Expected:** `MANGLING_DEFINES` contains symbol renames like `EXConstants=AppOneRN_EXConstants`

**Actual:** `MANGLING_DEFINES` is empty:
```
MANGLING_DEFINES =
MANGLED_SPECS_CHECKSUM = ...
```

### 3. Confirm built products exist in the wrong location

```bash
# The mangle script looks here (empty):
ls app-one/ios/Pods/build/Release-iphonesimulator/

# But xcodebuild put them here:
ls app-one/ios/build/Release-iphonesimulator/
# → EXConstants  ExpoModulesCore  ExpoAsset  ...
```

## Root Cause

In `expo-brownfield/cli/build/utils/mangle.js`, `buildPodTargets()` runs `xcodebuild` without a `SYMROOT` override. CocoaPods sets `BUILD_DIR` relative to the workspace root (`ios/build/`), but the script looks for products in `ios/Pods/build/Release-iphonesimulator/`.

### Suggested fix

```diff
// mangle.js — buildPodTargets()
-    return node_path_1.default.join(podsDir, BUILT_PRODUCTS_SUBDIR);
+    return node_path_1.default.join(podsDir, '..', BUILT_PRODUCTS_SUBDIR);
```

## Environment

- expo-brownfield: 56.0.9
- expo: 56.0.0-preview.10
- react-native: 0.85.3
- CocoaPods: 1.16.2
- Xcode: 16.4
- macOS: Darwin 25.4.0
