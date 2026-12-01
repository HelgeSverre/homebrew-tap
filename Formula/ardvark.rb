class Ardvark < Formula
  desc "Crawler and indexer for ARD (Agentic Resource Discovery) ai-catalog.json documents"
  homepage "https://ardvark.no"
  version "0.8.1"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/helgesverre/ardvark/releases/download/v0.8.1/ardvark-darwin-arm64"
      sha256 "d4bf1b3f1f34a3e8e00da46253a008887b5e404dec4edb93e4ce1b8174ad7eb5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/helgesverre/ardvark/releases/download/v0.8.1/ardvark-darwin-amd64"
      sha256 "ee1a5faf3e02974e43307e80b4ba5b3fc5c52fdea10fd999c539dcb8ef45a595"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/helgesverre/ardvark/releases/download/v0.8.1/ardvark-linux-arm64"
      sha256 "1afc65b648a02f656e72bf82b4812d75f834f8e93a2a33466a50264dc427372b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/helgesverre/ardvark/releases/download/v0.8.1/ardvark-linux-amd64"
      sha256 "5b6fc60fe7e0bf55cadae55ab48a22eb647abc7f4529e74f85955068e94d86c0"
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
