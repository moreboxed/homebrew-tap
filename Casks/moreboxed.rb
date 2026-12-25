cask "moreboxed" do
  version "0.2.3"
  sha256 "47a6cf6b4749a843bacdfdac352c608eaffa0b25a31f1d3162b4961b185e0025"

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
