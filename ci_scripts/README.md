# Xcode Cloud setup for Trio

## Required workflow environment variable

Add `TRIO_TEAM_ID` to the Xcode Cloud workflow's Environment variables.
Set it to the 10-character Apple Developer Team ID used by this app. Mark it
as a secret if your team's policy requires that; it is an identifier, not a
private signing key.

The post-clone hook writes this value to the ignored root-level
`ConfigOverride.xcconfig`, which is included by `Config.xcconfig` and supplies
`DEVELOPER_TEAM` to the Xcode project.

## Workflow configuration

- Repository: `type1ghost/Trio`
- Branch: `feat/boost-in-trio` (or another branch you intentionally build)
- Open the `Trio.xcworkspace` workspace.
- Select the `Trio` scheme.
- Configure the workflow's archive action for the intended distribution
  method and enable automatic signing where appropriate.
- Ensure the Apple Developer team has the required App IDs and capabilities
  for the iOS app, Watch app, and extensions.

## Build hooks

- `ci_post_clone.sh`: validates `TRIO_TEAM_ID`, creates
  `ConfigOverride.xcconfig`, restores the CI branch name on the checked-out
  commit for build metadata, and initializes all pinned submodules recursively.
- `ci_post_xcodebuild.sh`: prints a build summary and writes a diagnostic
  text file under DerivedData when that path is available. It does not change
  the archive or signing configuration.

Xcode Cloud still needs valid Apple Developer identifiers, capabilities,
provisioning, and signing access. These scripts cannot grant entitlements or
repair App Store Connect permissions.
