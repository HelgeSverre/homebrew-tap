class Files < Formula
  desc "Fast, git-aware directory tree for your terminal"
  homepage "https://github.com/HelgeSverre/files"
  version "0.4.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/HelgeSverre/files/releases/download/v0.4.2/files-macos-arm64.tar.gz"
      sha256 "9f127d9e904dc0c5a042450c9841666901935d355895ec34000c87cdb705f922"
    end
    if Hardware::CPU.intel?
      url "https://github.com/HelgeSverre/files/releases/download/v0.4.2/files-macos-x86_64.tar.gz"
      sha256 "9a6d6b3bfda178ed1b502de235bf3a64570871ab2f681b714951be08c91b1c76"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/HelgeSverre/files/releases/download/v0.4.2/files-linux-arm64.tar.gz"
      sha256 "86919550152a00c88cca82f1fd81cb13849c35ddf7b5c7e2e5147819d1d6b984"
    end
    if Hardware::CPU.intel?
      url "https://github.com/HelgeSverre/files/releases/download/v0.4.2/files-linux-x86_64.tar.gz"
      sha256 "3602c287621711e490fad8dda131bc8da88d7019c5a4d433df140bfd81b0bb2e"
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
