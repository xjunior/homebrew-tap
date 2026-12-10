class Tapas < Formula
  desc "Pulls a sample out of a MySQL database into a SQL file, keeping every reference intact"
  homepage "https://github.com/xjunior/tapas"
  version "3.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/xjunior/tapas/releases/download/v3.0.1/tapas-v3.0.1-aarch64-apple-darwin.tar.gz"
      sha256 "28231003692869cdd3eab58ae6c1ed11e9e2cc0765379de0fa2176e80b39876c"
    end
    on_intel do
      url "https://github.com/xjunior/tapas/releases/download/v3.0.1/tapas-v3.0.1-x86_64-apple-darwin.tar.gz"
      sha256 "cfc24e59b731fd6d3bc5494d9472880bc97524e61acd323d941ba11c52e8349b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xjunior/tapas/releases/download/v3.0.1/tapas-v3.0.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4bd4a1bb1a9f5569b91d62236bd96eec0a7b1e35f6c9190b5fd482f5710aab0f"
    end
    on_intel do
      url "https://github.com/xjunior/tapas/releases/download/v3.0.1/tapas-v3.0.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ee162b1cb5f76b228d9ed75ca284fad5cf745cddcaf4f844de19856f132da9d7"
    end
  end

  def install
    bin.install "tapas"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tapas --version")
  end
end
