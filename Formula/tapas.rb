class Tapas < Formula
  desc "Pulls a sample out of a MySQL database into a SQL file, keeping every reference intact"
  homepage "https://github.com/xjunior/tapas"
  version "1.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/xjunior/tapas/releases/download/v1.6.0/tapas-v1.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "3e7b1d48b1b125ebb2940169320f6529fb699ecec912fc6449c0dcfb66a11971"
    end
    on_intel do
      url "https://github.com/xjunior/tapas/releases/download/v1.6.0/tapas-v1.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "01e29a99ef08ab37acb3910dd35340be23481da03d126e6adc3c07339afee5f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xjunior/tapas/releases/download/v1.6.0/tapas-v1.6.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c17f9b9e998b13c87b4ca42fe7b80bb37c34dfbb872943add29d94154ccad3b1"
    end
    on_intel do
      url "https://github.com/xjunior/tapas/releases/download/v1.6.0/tapas-v1.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "261bb0507e498eade65341e0f4d621f276ee65d6ddd432cab1b45fcf5f26ea87"
    end
  end

  def install
    bin.install "tapas"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tapas --version")
  end
end
