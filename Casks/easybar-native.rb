cask "easybar-native" do
  version "0.4.2"
  sha256 "77117b02309e4c3cc0d504794cb3594378fba8d4ffe93a0a6fa9aec79b17f851"

  url "https://github.com/easybar-app/easybar-native/releases/download/v0.4.2/EasyBarNative-0.4.2.zip"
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
