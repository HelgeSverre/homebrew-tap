class Jake < Formula
  desc "Modern command runner with dependency tracking, built with Zig"
  homepage "https://www.jakefile.dev/"
  version "0.10.1"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/helgesverre/jake/releases/download/v0.10.1/jake-macos-aarch64"
      sha256 "c1ea9d82922ccb8dc4a4995d61c3d88e6b94432b5fe1f6391c0365edb2045f1c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/helgesverre/jake/releases/download/v0.10.1/jake-macos-x86_64"
      sha256 "b8e8b8f873c4d5d1d508331d871f74e0d6b615d3fd66d5df459deccb5ebaeed6"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/helgesverre/jake/releases/download/v0.10.1/jake-linux-aarch64"
      sha256 "eeefc43d4cd14025dd0b5645d55048fc7d50161d1535c369ee645e0b7284995c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/helgesverre/jake/releases/download/v0.10.1/jake-linux-x86_64"
      sha256 "20dd0e7d93a5dde04e3b684e554e4dfc1ea12c8121d7476bcb79348ffd2e2a30"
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
