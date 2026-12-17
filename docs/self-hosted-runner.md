# Self-hosted macOS runner

The GitHub Actions workflows that build, test, sign, or manage Apple
certificates require a self-hosted Apple Silicon Mac runner.

## Mac prerequisites

- Install Xcode 27 at `/Applications/Xcode_27.app`.
- Open Xcode and accept the Xcode license before running workflows.
- Install Homebrew.
- Install Ruby and Bundler, and ensure `ruby`, `gem`, and `bundle` are available
  to the account running the GitHub Actions runner.
- Keep the Mac online and available while workflows are running.

The workflows select Xcode 27 by setting `DEVELOPER_DIR` to
`$XCODE_APP/Contents/Developer`, with `XCODE_APP` defaulting to
`/Applications/Xcode_27.app`. Each qualifying job verifies that the installed
Xcode major version is 27 before continuing.

## Runner labels and registration

The workflows expect all three labels: `self-hosted`, `macOS`, and `ARM64`.
Register the runner separately in the repository or organization at
**Settings → Actions → Runners**. Runner registration is intentionally not
performed by these workflows.
