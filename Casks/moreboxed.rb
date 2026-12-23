cask "moreboxed" do
  version "0.2.1"
  sha256 "de3536313b4b32e38354ca8ee64c31424aa1ba3254951d735de69abefb89e444"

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
