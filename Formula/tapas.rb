class Tapas < Formula
  desc "Pulls a sample out of a MySQL database into a SQL file, keeping every reference intact"
  homepage "https://github.com/xjunior/tapas"
  version "1.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/xjunior/tapas/releases/download/v1.4.0/tapas-v1.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "e187078f4719b110e40725447a309d876baafe7c85f3472854cac30a5261e449"
    end
    on_intel do
      url "https://github.com/xjunior/tapas/releases/download/v1.4.0/tapas-v1.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "27a4688558ecdc2c376d98e16037209bc2bd7ef7eed2eeebc4f06275e6fd056a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xjunior/tapas/releases/download/v1.4.0/tapas-v1.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "86b2dd061741b1bc2ad43626ceba4a888b0342447b2cf6ffe68c946a8cfa0068"
    end
    on_intel do
      url "https://github.com/xjunior/tapas/releases/download/v1.4.0/tapas-v1.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c5dfc2ad1e8dd4dc1947eeecfde6954d4cd6d3b272aead3d4f2d2e5ac8609f83"
    end
  end

  def install
    bin.install "tapas"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tapas --version")
  end
end
