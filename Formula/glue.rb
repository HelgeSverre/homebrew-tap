class Glue < Formula
  desc "Terminal-native coding agent"
  homepage "https://getglue.dev"
  version "0.13.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/HelgeSverre/glue/releases/download/v0.13.2/glue-macos-arm64.tar.gz"
      sha256 "25fe0f6c8b034bc9851f3cc557c1aca626158c75fe2672a4fc11e05eca0dc9b8"
    end
    on_intel do
      odie "glue does not ship Intel Mac binaries. Apple Silicon (arm64) only."
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/HelgeSverre/glue/releases/download/v0.13.2/glue-linux-x64.tar.gz"
      sha256 "8312b129d45bf924582b7524fbde9dec23a8dd33fc670d52ec448abbb3d4b776"
    end
    on_arm do
      url "https://github.com/HelgeSverre/glue/releases/download/v0.13.2/glue-linux-arm64.tar.gz"
      sha256 "beddf52ad64f66dbbec606fd3460f1774c25a20fc96d90a7f6e7e833fd97797c"
    end
  end

  def install
    bin.install "glue"
  end

  test do
    assert_match(/\d+\.\d+\.\d+/, shell_output("#{bin}/glue --version"))
  end
end
