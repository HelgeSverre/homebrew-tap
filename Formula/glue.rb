class Glue < Formula
  desc "Terminal-native coding agent"
  homepage "https://getglue.dev"
  version "0.13.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/HelgeSverre/glue/releases/download/v0.13.0/glue-macos-arm64.tar.gz"
      sha256 "22787d4c0c3dfac697a6cf96417d4d4870213f046fbb3ca9cabcdb353c42317d"
    end
    on_intel do
      odie "glue does not ship Intel Mac binaries. Apple Silicon (arm64) only."
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/HelgeSverre/glue/releases/download/v0.13.0/glue-linux-x64.tar.gz"
      sha256 "cf65cbee3e2a50b15846e1b2d72a689dac0204aba4a472fc628a32e663090945"
    end
    on_arm do
      url "https://github.com/HelgeSverre/glue/releases/download/v0.13.0/glue-linux-arm64.tar.gz"
      sha256 "ec0d8c35b1cbffa8c9acbb6c98c170c54362b51235a54cd2047f50157eb318d8"
    end
  end

  def install
    bin.install "glue"
  end

  test do
    assert_match(/\d+\.\d+\.\d+/, shell_output("#{bin}/glue --version"))
  end
end
