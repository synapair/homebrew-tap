class Cfdrop < Formula
  desc "CF Drop — BYOA static file hosting & sharing on Cloudflare Workers, R2, and KV"
  homepage "https://github.com/synapair/cfdrop"
  version "0.2.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/synapair/cfdrop/releases/download/v#{version}/cfdrop-cli-darwin-arm64.tar.gz"
      sha256 "1970a2b8be057ec3f8f6dbf75fb7b39290aace23634082d14c8d878ebe6b4e47"
    else
      url "https://github.com/synapair/cfdrop/releases/download/v#{version}/cfdrop-cli-darwin-x64.tar.gz"
      sha256 "125b1ab0018d6ab55f69295243ee27eac64bb6d3e75c525bee81b7c887e08ad6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/synapair/cfdrop/releases/download/v#{version}/cfdrop-cli-linux-arm64.tar.gz"
      sha256 "be79d4589f534dacc10cac7c90072a28e91e6739ab848814f488b2334362a77d"
    else
      url "https://github.com/synapair/cfdrop/releases/download/v#{version}/cfdrop-cli-linux-x64.tar.gz"
      sha256 "2fe9c6cec568ed52ba6a5f907bb7971ac6238e684011dfa5e0d1f9e7ab6c6855"
    end
  end

  def install
    bin.install "cfdrop"
  end

  test do
    assert_match "CF Drop (cfdrop) v#{version}", shell_output("#{bin}/cfdrop --version")
  end
end
