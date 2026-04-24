cask "vigilhq" do
  version "0.1.0"
  sha256 "ebfc53f2982748ce1c08de783c2a752190021763041a3e59f346eac0244e8a69"

  url "https://dl.vigilhq.app/VigilHQ.zip"
  name "VigilHQ"
  desc "macOS AI agent control center — monitor, approve, jump"
  homepage "https://vigilhq.app"

  depends_on macos: ">= :sonoma"

  app "VigilHQ.app"

  # Unsigned build notice — first launch requires right-click → Open
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/VigilHQ.app"],
                   sudo: false
  end

  zap trash: [
    "~/.vigilhq",
    "~/Library/Preferences/app.vigilhq.desktop.plist",
    "~/Library/Application Support/VigilHQ",
    "~/Library/Caches/VigilHQ",
  ]
end
