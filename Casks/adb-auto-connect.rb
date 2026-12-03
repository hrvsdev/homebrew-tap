cask "adb-auto-connect" do
  version "1.0.0"
  sha256 "e9d4fcbcbfb91d6f5b4bc02b96a96b3dd9fff1762f94fe9c9312a2355e25de4c"

  url "https://github.com/hrvsdev/adb-auto-connect/releases/download/v#{version}/ADBAutoConnect-v#{version}.zip"
  name "ADB Auto Connect"
  desc "Lightweight native macOS menu bar app for Android Wireless Debugging"
  homepage "https://github.com/hrvsdev/adb-auto-connect"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "ADB Auto Connect.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/ADB Auto Connect.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Preferences/com.harshvyas.adb-auto-connect.plist",
  ]

  caveats <<~EOS
    ADB Auto Connect requires Android Platform-Tools (`adb`).
    If you don't have Android Studio installed, install `adb` via:
      brew install --cask android-platform-tools
  EOS
end
