class Tapas < Formula
  desc "Pulls a sample out of a MySQL database into a SQL file, keeping every reference intact"
  homepage "https://github.com/xjunior/tapas"
  version "1.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/xjunior/tapas/releases/download/v1.0.1/tapas-v1.0.1-aarch64-apple-darwin.tar.gz"
      sha256 "8ad43a3be63625f45255dc3651dcc04565dc771139c9187c9bd0b36a60deffd8"
    end
    on_intel do
      url "https://github.com/xjunior/tapas/releases/download/v1.0.1/tapas-v1.0.1-x86_64-apple-darwin.tar.gz"
      sha256 "cc348e31fc6711f6a1ab515a0b212cdc6649ca3bb9e07b5e6b5e06a53b89233d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xjunior/tapas/releases/download/v1.0.1/tapas-v1.0.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2a2f9a40e98de7f1ef602127cc07bfe25490f86f66027c784c3444f74c42fde3"
    end
    on_intel do
      url "https://github.com/xjunior/tapas/releases/download/v1.0.1/tapas-v1.0.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "21911af5d88d83b69616e82591a4c099a68e0fbc9070a9684896d3193cf5b288"
    end
  end

  def install
    bin.install "tapas"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tapas --version")
  end
end
