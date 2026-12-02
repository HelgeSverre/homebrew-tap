class Files < Formula
  desc "Fast, git-aware directory tree for your terminal"
  homepage "https://github.com/HelgeSverre/files"
  version "0.4.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/HelgeSverre/files/releases/download/v0.4.1/files-macos-arm64.tar.gz"
      sha256 "bd7c134ffe269ca53d54446c601060bacd0a2e4a57d8be9229a19a84cd4222db"
    end
    if Hardware::CPU.intel?
      url "https://github.com/HelgeSverre/files/releases/download/v0.4.1/files-macos-x86_64.tar.gz"
      sha256 "5c67865e44733af096419227b5d2b8124e778f446647c744c2729ac4eae56115"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/HelgeSverre/files/releases/download/v0.4.1/files-linux-arm64.tar.gz"
      sha256 "14ff5995cdc09011c28835c057813f4d777fdd69173179c4549baa8f59b09905"
    end
    if Hardware::CPU.intel?
      url "https://github.com/HelgeSverre/files/releases/download/v0.4.1/files-linux-x86_64.tar.gz"
      sha256 "5a443d8f072f332d02e7ee763e7010b08c27a8c93ee74cee46e9a2978b300136"
    end
  end
  license "MIT"

  def install
    bin.install "files"
  end

  test do
    assert_match "files", shell_output("#{bin}/files --version")
  end
end
