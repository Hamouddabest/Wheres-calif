# App identity audit

## Main application target

The Xcode project currently identifies the main app target as:

- Xcode project: Application/Dopamine.xcodeproj
- Scheme: Dopamine (referenced by Application/Makefile)
- Bundle identifier: com.opa334.Dopamine
- Deployment target: iOS 15.0
- Device families: iPhone and iPad
- Generated Info.plist: enabled in the app target build settings

## Why the identifiers have not been changed yet

This project is a fork of a mature jailbreak codebase. Bundle identifiers and product names can be referenced by helper tools, package metadata, URL schemes, installation scripts, launch services, and update logic. A blind global replacement could make a build inconsistent or prevent an app from launching.

The project also contains separate helper/tool targets with their own identifiers. They must not be accidentally renamed as if they were the main app.

## Safe next steps

1. Trace every reference to the main app bundle identifier.
2. Determine whether helper tools and package metadata expect the original identifier.
3. Plan a coordinated app identity change with a dedicated migration commit.
4. Build and test the app on supported development hardware before publishing artifacts.

No bundle identifier, signing setting, entitlement, exploit implementation, or kernel component was modified during this audit.
