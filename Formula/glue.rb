class Glue < Formula
  desc "Terminal-native coding agent"
  homepage "https://getglue.dev"
  version "0.13.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/HelgeSverre/glue/releases/download/v0.13.1/glue-macos-arm64.tar.gz"
      sha256 "9063e86cd3681849cbee588a418d3763fb1d4349d98467157ee95d5d3db2fbda"
    end
    on_intel do
      odie "glue does not ship Intel Mac binaries. Apple Silicon (arm64) only."
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/HelgeSverre/glue/releases/download/v0.13.1/glue-linux-x64.tar.gz"
      sha256 "932f1493fca051d1bf5684795eac6af3f943aec868807d8f25e9867e2bdf217b"
    end
    on_arm do
      url "https://github.com/HelgeSverre/glue/releases/download/v0.13.1/glue-linux-arm64.tar.gz"
      sha256 "da5fc2ee90fbf88dc224b9832ba9f568bdc61ed5e5b85d86272a2ec3d31c64af"
    end
  end

  def install
    bin.install "glue"
  end

  test do
    assert_match(/\d+\.\d+\.\d+/, shell_output("#{bin}/glue --version"))
  end
end
