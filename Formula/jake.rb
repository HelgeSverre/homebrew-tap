class Jake < Formula
  desc "Modern command runner with dependency tracking, built with Zig"
  homepage "https://www.jakefile.dev/"
  version "0.10.2"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/helgesverre/jake/releases/download/v0.10.2/jake-macos-aarch64"
      sha256 "af72c3c8c5e749d93a739b7d2c32a8a726a822b72db44b99b00894e61468e499"
    end
    if Hardware::CPU.intel?
      url "https://github.com/helgesverre/jake/releases/download/v0.10.2/jake-macos-x86_64"
      sha256 "625ee505dac3e1a6be05c9484e0280a1c53dccba7cd2cb5def19b153654fcc9a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/helgesverre/jake/releases/download/v0.10.2/jake-linux-aarch64"
      sha256 "64cadc0e6f26bd96ec8c763e18e551499705fc009e39b16693df887261655aea"
    end
    if Hardware::CPU.intel?
      url "https://github.com/helgesverre/jake/releases/download/v0.10.2/jake-linux-x86_64"
      sha256 "53b9bb4be430c23a1c168725b6de20888689784a03f2d2b2434ef0321ebbdf28"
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
