cask "v2mac" do
  version "1.17.1"

  on_arm do
    sha256 "5590385353f6248f87b1268efd2470450b820a6bce602128b2ca7a7e9875f496"

    url "https://github.com/v2macapp/v2mac/releases/download/v#{version}/V2Mac-#{version}.dmg"
  end
  on_intel do
    sha256 "db257cecf39228a5b7e8583b409bea7f854db52332bbac09c3b0765a53a27037"

    url "https://github.com/v2macapp/v2mac/releases/download/v#{version}/V2Mac-#{version}-intel.dmg"
  end

  name "V2Mac"
  desc "Menu bar client for Xray-core"
  homepage "https://github.com/v2macapp/v2mac"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself in place, so `brew upgrade` leaves it alone.
  auto_updates true
  depends_on macos: :sonoma

  app "V2Mac.app"
  binary "V2Mac.app/Contents/Helpers/v2mac"

  # The app is ad-hoc signed and not notarized, so Gatekeeper would block the first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/V2Mac.app"]
  end

  # The root helper that the app installs the first time TUN mode or the kill switch is used.
  uninstall launchctl: "io.github.lordversa.v2mac.privileged",
            quit:      "io.github.lordversa.v2mac",
            delete:    "/Library/PrivilegedHelperTools/io.github.lordversa.v2mac.privileged"

  zap trash: [
    "~/Library/Application Support/v2mac",
    "~/Library/Preferences/io.github.lordversa.v2mac.plist",
  ]
end
