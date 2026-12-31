cask "quantap" do
  version "0.3.406"
  sha256 "57486c35a4190bc34af06c51e887d335eb8b484eeb5c81718a269506f163de38"

  url "https://github.com/cpm-code/Quantap/releases/download/v#{version}/Quantap-#{version}.dmg"
  name "Quantap"
  desc "Bit-perfect Apple Music bridge for macOS with auto rate-switching, UPnP/DLNA, and DSP"
  homepage "https://github.com/cpm-code/Quantap"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on macos: :sequoia
  depends_on arch: :arm64

  app "Quantap.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Quantap.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/Quantap",
    "~/Library/Preferences/com.quantap.app.plist",
  ]
end
