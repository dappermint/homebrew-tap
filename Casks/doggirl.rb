cask "doggirl" do
  version "0.5.2"
  sha256 "7118cace950727194a1bbe291cd79eff02ecc16463e4fb7c245b696fe93a921d"

  url "https://github.com/dappermint/doggirl/releases/download/v#{version}/Doggirl-#{version}-arm64.tar.gz"
  name "Doggirl"
  desc "Performance-focused fork of the Ladybird web browser"
  homepage "https://github.com/dappermint/doggirl"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Doggirl.app"

  uninstall quit: "dev.dappermint.doggirl"

  zap trash: [
    "~/Library/Preferences/dev.dappermint.doggirl.plist",
    "~/Library/Saved Application State/dev.dappermint.doggirl.savedState",
  ]

  caveats <<~EOS
    Doggirl requires macOS 14.4 or later. This pre-alpha build is ad hoc signed
    and has not been notarised by Apple.
  EOS
end
