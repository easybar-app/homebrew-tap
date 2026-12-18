cask "easybar-native" do
  version "0.5.0"
  sha256 "c58912ae314a76a2a421b0ba93c95947c47f4e845628e3ba318b5f588beb9294"

  url "https://github.com/easybar-app/easybar-native/releases/download/v0.5.0/EasyBarNative-0.5.0.zip"
  name "EasyBar Native"
  desc "Native macOS menu-bar frontend for EasyBarKit Lua widgets"
  homepage "https://github.com/easybar-app/easybar-native"

  depends_on formula: "lua"
  depends_on macos: :sonoma

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/EasyBarNative.app"],
        must_succeed: false
  end

  app "EasyBarNative.app"
  binary "#{appdir}/EasyBarNative.app/Contents/MacOS/easybar-native", target: "easybar-native"

  zap trash: [
    "~/.config/easybar-native",
    "~/.local/share/easybar-native",
    "~/.local/state/easybar-native",
  ]
end
