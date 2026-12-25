class Cfdrop < Formula
  desc "Share files from your own Cloudflare account"
  homepage "https://github.com/synapair/cfdrop"
  version "0.4.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/synapair/cfdrop/releases/download/v#{version}/cfdrop-cli-darwin-arm64.tar.gz"
      sha256 "61edf7315c7d0dd88892c88822b33df5e2e0370e1b45cacd44ea9b1de8fab363"
    else
      url "https://github.com/synapair/cfdrop/releases/download/v#{version}/cfdrop-cli-darwin-x64.tar.gz"
      sha256 "79a8c09c335573000cadb250f7b80f1423440eda8835d9c87a078b288e43405a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/synapair/cfdrop/releases/download/v#{version}/cfdrop-cli-linux-arm64.tar.gz"
      sha256 "9671bb9ff016a1a7b16cd35e87c1c7f5b0aca842694da83be3e6739ddc465c8d"
    else
      url "https://github.com/synapair/cfdrop/releases/download/v#{version}/cfdrop-cli-linux-x64.tar.gz"
      sha256 "dc5ff84211e9c5fdefce85da663489c5912a855d0ff5d9acf640453bbdb225a0"
    end
  end

  def install
    bin.install "cfdrop"
  end

  test do
    assert_match "CF Drop (cfdrop) v#{version}", shell_output("#{bin}/cfdrop --version")
  end
end
