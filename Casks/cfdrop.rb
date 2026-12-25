cask "cfdrop" do
  arch arm: "arm64", intel: "x64"

  version "0.4.1"
  sha256 arm:   "78086c39eb1a4cd795909912d425d905a47493d2147fe806ae5a02137dce82f1",
         intel: "672131d55a69fc4fef6c7619f2f005160516d574dd85bcafa6c88c6af0330bf5"

  url "https://github.com/synapair/cfdrop/releases/download/v#{version}/cfdrop-app-darwin-#{arch}.app.zip"
  name "CF Drop"
  desc "Share files from your own Cloudflare account"
  homepage "https://github.com/synapair/cfdrop"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "CF Drop.app"

  # The Services entries were created by versions before the native app.
  zap trash: [
    "~/.config/cfdrop",
    "~/Library/Application Support/CF Drop",
    "~/Library/Preferences/dev.cfdrop.app.plist",
    "~/Library/Services/CF Drop - Open.workflow",
    "~/Library/Services/CF Drop - Share.workflow",
  ]
end
