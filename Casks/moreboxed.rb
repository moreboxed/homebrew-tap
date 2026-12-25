cask "moreboxed" do
  version "0.2.2"
  sha256 "8f65540faeb4d259f48264bf4c82dfe79c5da4431d9d8925b6b01cac7094bf01"

  url "https://github.com/moreboxed/releases/releases/download/v#{version}/Moreboxed-#{version}-arm64.zip"
  name "Moreboxed"
  desc "Native macOS virtual machine manager for Linux, macOS, Windows 11, and Android"
  homepage "https://moreboxed.com"

  depends_on macos: ">= :sequoia"
  depends_on arch: :arm64
  auto_updates true

  app "Moreboxed.app"
  binary "#{appdir}/Moreboxed.app/Contents/MacOS/mb"

  zap trash: [
    "~/.mb",
  ]
end
