class Cfdrop < Formula
  desc "Share files from your own Cloudflare account"
  homepage "https://github.com/synapair/cfdrop"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/synapair/cfdrop/releases/download/v#{version}/cfdrop-cli-darwin-arm64.tar.gz"
      sha256 "5a58b5b93e67950f1a65473056bbd992b9c22c469837dac23149067d88a83c99"
    else
      url "https://github.com/synapair/cfdrop/releases/download/v#{version}/cfdrop-cli-darwin-x64.tar.gz"
      sha256 "5329720fa30db85c9f26efb02c05c8e562566d3f23e7a827127ea60e6758a1a2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/synapair/cfdrop/releases/download/v#{version}/cfdrop-cli-linux-arm64.tar.gz"
      sha256 "8bef5bd7cea06c36d27cd9aa1790bc30224b6008a508f1cecfa9318d0b2cb368"
    else
      url "https://github.com/synapair/cfdrop/releases/download/v#{version}/cfdrop-cli-linux-x64.tar.gz"
      sha256 "f2f3f1ed4ed65d18c3566c82dee5f17dfca5f2ad0c3ae639052bfcd4b1b30cbb"
    end
  end

  def install
    bin.install "cfdrop"
  end

  test do
    assert_match "CF Drop (cfdrop) v#{version}", shell_output("#{bin}/cfdrop --version")
  end
end
