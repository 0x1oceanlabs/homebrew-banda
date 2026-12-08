# Written by the release workflow of 0x1oceanlabs/banda
# (scripts/cask.mjs): a change here is lost at the next release.
cask "banda" do
  version "0.2311.0"
  sha256 "83fe0f1bee7cd6e071fa183ee30c91f566c9ef45c4cc50d42eb3feb344da9105"

  url "https://github.com/0x1oceanlabs/banda/releases/download/v#{version}/banda-#{version}-arm64.zip"
  name "Banda"
  desc "Tiling workspace for working with Agents"
  homepage "https://banda.so"

  depends_on arch: :arm64

  app "banda.app", target: "Banda.app"

  # Signed ad hoc, not notarized: without its quarantine Gatekeeper lets it
  # open. Homebrew's own steps, as its Ruby postflight is deprecated.
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Banda.app"]
  end

  # The engine's launchd job (ADR 0086, decision 1): only zap takes it
  # away, so an upgrade, whose uninstall runs, leaves the engine and its
  # Agents running (decision 6).
  zap launchctl: "so.banda.app.engine",
      trash:     [
        "~/Library/LaunchAgents/so.banda.app.engine.plist",
        "~/Library/Application Support/banda",
        "~/Library/Application Support/Banda",
        "~/Library/Caches/so.banda.app",
        "~/Library/Caches/so.banda.app.ShipIt",
        "~/Library/Preferences/so.banda.app.plist",
        "~/Library/Saved Application State/so.banda.app.savedState",
      ]
end
