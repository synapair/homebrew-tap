class Cfdrop < Formula
  desc "CF Drop — BYOA static file hosting & sharing on Cloudflare Workers, R2, and KV"
  homepage "https://github.com/synapair/cfdrop"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/synapair/cfdrop/releases/download/v#{version}/cfdrop-cli-darwin-arm64.tar.gz"
      sha256 "1ec9b1df05251b99b9edb70f76388c2e879f6ea64c96c86c4c9cba324d200408"
    else
      url "https://github.com/synapair/cfdrop/releases/download/v#{version}/cfdrop-cli-darwin-x64.tar.gz"
      sha256 "e44f572b38a40a704db19fab36b867bf6968545378a230963111ed74b10f2346"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/synapair/cfdrop/releases/download/v#{version}/cfdrop-cli-linux-arm64.tar.gz"
      sha256 "848fee805bdcbf560e59efc9c490b3106125ad3eba1acd81e3838d9f43cd9633"
    else
      url "https://github.com/synapair/cfdrop/releases/download/v#{version}/cfdrop-cli-linux-x64.tar.gz"
      sha256 "7b3a20e905e615f11a9da457f7171b33aa8bb4e01be367d4a89fc9db8aa2c3e1"
    end
  end

  def install
    bin.install "cfdrop"
  end

  test do
    assert_match "CF Drop (cfdrop) v#{version}", shell_output("#{bin}/cfdrop --version")
  end
end
