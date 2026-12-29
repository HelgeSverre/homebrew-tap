class Glue < Formula
  desc "Terminal-native coding agent"
  homepage "https://getglue.dev"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/HelgeSverre/glue/releases/download/v0.10.0/glue-macos-arm64.tar.gz"
      sha256 "1a42a2a8a4ed521ee5c96564ab589f5a842fb56b7c6717c7be846616ffb10ab6"
    end
    on_intel do
      odie "glue does not ship Intel Mac binaries. Apple Silicon (arm64) only."
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/HelgeSverre/glue/releases/download/v0.10.0/glue-linux-x64.tar.gz"
      sha256 "13add61832f47610e969c304e7ef316cefc9f3b8166a73cb9aeca82af7e62108"
    end
    on_arm do
      url "https://github.com/HelgeSverre/glue/releases/download/v0.10.0/glue-linux-arm64.tar.gz"
      sha256 "2667de1fa00de5dbbf9b77bf4eb3568ca60415928517f20a5fe0caf66276eb71"
    end
  end

  def install
    bin.install "glue"
  end

  test do
    assert_match(/\d+\.\d+\.\d+/, shell_output("#{bin}/glue --version"))
  end
end
