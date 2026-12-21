cask "cfdrop" do
  arch arm: "arm64", intel: "x64"

  version "0.3.0"
  sha256 arm:   "896996ec459c5439cc8d6d6a49c6974442c7075c5fa157b7dca26abed28adf51",
         intel: "68b19992e151d8612104305626a16ea9a63c621227fecdf7582c88cff347a963"

  url "https://github.com/synapair/cfdrop/releases/download/v#{version}/cfdrop-app-darwin-#{arch}.app.zip"
  name "CF Drop"
  desc "BYOA static file hosting & sharing on Cloudflare Workers, R2, and Workers KV"
  homepage "https://github.com/synapair/cfdrop"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "CF Drop.app"

  # Finder Quick Actions the app registers on first launch.
  uninstall delete: [
    "~/Library/Services/CF Drop - Open.workflow",
    "~/Library/Services/CF Drop - Share.workflow",
  ]

  zap trash: [
    "~/.config/cfdrop",
    "~/Library/Application Support/CF Drop",
  ]
end
