class Jake < Formula
  desc "Modern command runner with dependency tracking, built with Zig"
  homepage "https://www.jakefile.dev/"
  version "0.10.0"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/helgesverre/jake/releases/download/v0.10.0/jake-macos-aarch64"
      sha256 "d773cb8d0c1b739aca17b3e72ae55371331192b6c11ae8e2fd735c5c1d5ff66c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/helgesverre/jake/releases/download/v0.10.0/jake-macos-x86_64"
      sha256 "6a80b9ba2b9261d39ee37bf895b530dae7c178558027a1926be725d91aeb05e5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/helgesverre/jake/releases/download/v0.10.0/jake-linux-aarch64"
      sha256 "bf29e865a7d9f0e3a0a68edd219606f9f1d211e6a5696c7bc0a27553584bfe6b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/helgesverre/jake/releases/download/v0.10.0/jake-linux-x86_64"
      sha256 "a0aa4cc99b70d3fa4610316ee6e27678fc88c73fee884666c5d5643cb07f092a"
    end
  end

  def install
    os = OS.mac? ? "macos" : "linux"
    arch = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    bin.install "jake-#{os}-#{arch}" => "jake"
  end

  test do
    assert_match "jake", shell_output("#{bin}/jake --version")
  end
end
