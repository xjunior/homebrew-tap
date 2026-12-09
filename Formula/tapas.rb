class Tapas < Formula
  desc "Pulls a sample out of a MySQL database into a SQL file, keeping every reference intact"
  homepage "https://github.com/xjunior/tapas"
  version "3.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/xjunior/tapas/releases/download/v3.0.0/tapas-v3.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "0e8dbc31ed95c76cd3f727465fa718c99398c69dfb2b62b5a37f22a7fb9e92a5"
    end
    on_intel do
      url "https://github.com/xjunior/tapas/releases/download/v3.0.0/tapas-v3.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "5d59947ca0da62ac4a6b81c6ee5cd1cf5e84fedba80e16b1ee2118d888d9cfa0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xjunior/tapas/releases/download/v3.0.0/tapas-v3.0.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1aa4e0e994db17def3eadaa95cee5cf8b0629d2b251ca88fd601e88ec290aad7"
    end
    on_intel do
      url "https://github.com/xjunior/tapas/releases/download/v3.0.0/tapas-v3.0.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "14c4c41cb42672f3f117130df149987395b3051a4972b95c91c11308c8585e1f"
    end
  end

  def install
    bin.install "tapas"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tapas --version")
  end
end
