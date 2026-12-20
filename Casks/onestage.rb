# Written to perfect-things/homebrew-tap by the release workflow of perfect-things/onestage, which
# fills in version and sha256. Edit it there, in .github/cask.rb.
cask "onestage" do
  version "0.1.0"
  sha256 "a4e9ad73be6844e4d67dab5ced172ce20f321f405643d074c9c5e31150f19bae"

  url "https://github.com/perfect-things/onestage/releases/download/v#{version}/OneStage-#{version}.zip"
  name "OneStage"
  desc "Window manager with one active window and the rest in a sidebar"
  homepage "https://github.com/perfect-things/onestage"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "OneStage.app"

  # Self-signed, not notarized: strip the quarantine flag so Gatekeeper doesn't block launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/OneStage.app"]
  end

  uninstall quit: "dev.onestage.app"

  zap trash: "~/Library/Preferences/dev.onestage.app.plist"
end
