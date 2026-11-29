class Tapas < Formula
  desc "Pulls a sample out of a MySQL database into a SQL file, keeping every reference intact"
  homepage "https://github.com/xjunior/tapas"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/xjunior/tapas/releases/download/v1.2.0/tapas-v1.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "25142ac611a2f7509cec32e3759f1cb48768d6152fbaf685ee71064c093497f5"
    end
    on_intel do
      url "https://github.com/xjunior/tapas/releases/download/v1.2.0/tapas-v1.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "558405dd724e86b2a1e302aa5c01561b23d3679e10c5eb094cdfcab1d6180fa0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xjunior/tapas/releases/download/v1.2.0/tapas-v1.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d46c799159dccb52556975048a5650b38e04f5a5bafbb6bfc05c1c0f609a621a"
    end
    on_intel do
      url "https://github.com/xjunior/tapas/releases/download/v1.2.0/tapas-v1.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4010d18e83f3f5c9625d3139ea480a68cfa475a4dd04423cc225b98976193238"
    end
  end

  def install
    bin.install "tapas"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tapas --version")
  end
end
