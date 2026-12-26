cask "paneleter" do
  version "0.2.11"
  sha256 "819d714eb08cf185eaddc8fcccb1bcc08e058391884c26b146ce461800f1e149"

  url "https://github.com/lambdalisue/paneleter/releases/download/v#{version}/paneleter-#{version}-macos-arm64.zip"
  name "Paneleter"
  desc "Window manager that places windows into panels drawn on a screen grid"
  homepage "https://paneleter.lambdalisue.com/"

  depends_on arch: :arm64
  # The app opens at login through SMAppService, which came with Ventura.
  depends_on macos: :ventura

  app "Paneleter.app"
  binary "#{appdir}/Paneleter.app/Contents/MacOS/paneleter"

  # Paneleter is signed by a self-signed certificate, not by an Apple
  # Developer ID, nor notarized, so Gatekeeper refuses the quarantined bundle
  # and Homebrew no longer offers --no-quarantine.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Paneleter.app"]
  end

  uninstall quit: "io.github.lambdalisue.paneleter"

  zap trash: [
    "~/.config/paneleter",
    "~/.local/state/paneleter",
    "~/Library/Logs/Paneleter",
  ]
end
