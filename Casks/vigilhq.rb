cask "vigilhq" do
  version "0.1.1"
  sha256 "f39cf035c866b19267c829b7f6858c7f49a5bc3a8ed8732d522414cc6bd4d59c"

  url "https://dl.vigilhq.app/VigilHQ-v#{version}.zip"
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
