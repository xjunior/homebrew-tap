class Tapas < Formula
  desc "Pulls a sample out of a MySQL database into a SQL file, keeping every reference intact"
  homepage "https://github.com/xjunior/tapas"
  version "1.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/xjunior/tapas/releases/download/v1.5.0/tapas-v1.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "8132b0dd5dea4a3ffbc012b9bd48cbf3e4b9cff0ef9c44c2677fb9d2cfb0552b"
    end
    on_intel do
      url "https://github.com/xjunior/tapas/releases/download/v1.5.0/tapas-v1.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "164fce05ba38b2f206b02259a38f665f50d65e6bbfe4a6c65bcb8cb2096c995f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xjunior/tapas/releases/download/v1.5.0/tapas-v1.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "baa5990abde04140bdd5ae194065b0b004bfdf9e1aefb59ff1874ed31990caa2"
    end
    on_intel do
      url "https://github.com/xjunior/tapas/releases/download/v1.5.0/tapas-v1.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4f8347f85c804d46f809e3b2d9005733c2fc2f4443c7d334786a55b2096f00e7"
    end
  end

  def install
    bin.install "tapas"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tapas --version")
  end
end
