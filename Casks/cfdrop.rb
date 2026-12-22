cask "cfdrop" do
  arch arm: "arm64", intel: "x64"

  version "0.4.0"
  sha256 arm:   "f2de9cb4afc354100fedafba019d2d79532c4513aeae433bb51504e2176cbfcd",
         intel: "5bff74d7bab5354098a47de3079b3c53bdb9f41046de3c8383e752f2b3baa294"

  url "https://github.com/synapair/cfdrop/releases/download/v#{version}/cfdrop-app-darwin-#{arch}.app.zip"
  name "CF Drop"
  desc "Share files from your own Cloudflare account"
  homepage "https://github.com/synapair/cfdrop"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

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
