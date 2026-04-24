cask "vigilhq" do
  version "0.1.0"
  sha256 "1e627b6c1aa4840071c48b337d1c9eaeac86f3213e19fa62f55e6b933a73e026"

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
