cask "moreboxed" do
  version "0.1.69"
  sha256 "112a6acab8924c4d925480fa701c23b814ec7ed1213282b9450e25a6f5143b37"

  url "https://github.com/moreboxed/releases/releases/download/v#{version}/Moreboxed-#{version}.zip"
  name "Moreboxed"
  desc "Fast, local macOS virtual machines"
  homepage "https://moreboxed.com"

  auto_updates true

  app "Moreboxed.app"
end
