cask "cfdrop" do
  arch arm: "arm64", intel: "x64"

  version "0.2.2"
  sha256 arm:   "8da4e2537f949d48a234ca9416ae38dc2ef5b3f7889d3e516adf55d7cd50a010",
         intel: "8ea47d9a1e67c48d730cfc3d2476046ad2046d641341d4796b6be93af9ef7707"

  url "https://github.com/synapair/cfdrop/releases/download/v#{version}/cfdrop-app-darwin-#{arch}.app.zip"
  name "CF Drop"
  desc "BYOA static file hosting & sharing on Cloudflare Workers, R2, and Workers KV"
  homepage "https://github.com/synapair/cfdrop"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "CF Drop.app"

  zap trash: [
    "~/.config/cfdrop",
  ]
end
