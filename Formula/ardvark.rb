class Ardvark < Formula
  desc "Crawler and indexer for ARD (Agentic Resource Discovery) ai-catalog.json documents"
  homepage "https://ardvark.no"
  version "0.7.1"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/helgesverre/ardvark/releases/download/v0.7.1/ardvark-darwin-arm64"
      sha256 "1c4c3faa2094bbcc4bd2511cd834cf5a80307686d5eb39c70ed0f12b2cfe25c4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/helgesverre/ardvark/releases/download/v0.7.1/ardvark-darwin-amd64"
      sha256 "f1dcdb85f0d0f4c42f68f33b246076e9f1a4f2c87843c94efc5aeade03c755c0"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/helgesverre/ardvark/releases/download/v0.7.1/ardvark-linux-arm64"
      sha256 "a5cd809ca0cd77e812aea12ce312ba637c291597c0a6a1a43e5006b6634eaf51"
    end
    if Hardware::CPU.intel?
      url "https://github.com/helgesverre/ardvark/releases/download/v0.7.1/ardvark-linux-amd64"
      sha256 "645f3804249a399d3536a62bc6ee6ba7a009b2755bdbf9db77f2ffd6dee633bf"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "ardvark-#{os}-#{arch}" => "ardvark"
  end

  test do
    assert_match "ardvark", shell_output("#{bin}/ardvark --version")
  end
end
