cask "vigilhq" do
  version "0.1.0"
  sha256 "506019009f9367b1c2f7a0cea973cb47b93d85054a43b4b1e86cd328d9128068"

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
