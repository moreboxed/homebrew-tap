cask "moreboxed" do
  version "0.2.0"
  sha256 "cfb69acf1055316bf22d2f394b234f5049514874cb8ef4236499f0226be44b43"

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
