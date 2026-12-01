class Ardvark < Formula
  desc "Crawler and indexer for ARD (Agentic Resource Discovery) ai-catalog.json documents"
  homepage "https://ardvark.no"
  version "0.8.0"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/helgesverre/ardvark/releases/download/v0.8.0/ardvark-darwin-arm64"
      sha256 "3245088b4468d273c2bb1e0bd085e69d18ed40c9d95c86abc834e128f5244311"
    end
    if Hardware::CPU.intel?
      url "https://github.com/helgesverre/ardvark/releases/download/v0.8.0/ardvark-darwin-amd64"
      sha256 "6b3c52413c9360969b281f7d3c81befe76f9986d2e8939ad97dc4c89f56516b9"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/helgesverre/ardvark/releases/download/v0.8.0/ardvark-linux-arm64"
      sha256 "10441bcc6e3d14e65ca256db8908288ed491b6b31509c37203d11b1973b9887a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/helgesverre/ardvark/releases/download/v0.8.0/ardvark-linux-amd64"
      sha256 "0ea775d982147536431564f079e3ffec5479c6a014c9d0232c6463a4401cc13d"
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
