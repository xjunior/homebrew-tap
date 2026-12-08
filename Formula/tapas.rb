class Tapas < Formula
  desc "Pulls a sample out of a MySQL database into a SQL file, keeping every reference intact"
  homepage "https://github.com/xjunior/tapas"
  version "2.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/xjunior/tapas/releases/download/v2.1.0/tapas-v2.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "ff6d6896f6e616435200161a11680f4afc43f65539d289366b22ba400425cd0e"
    end
    on_intel do
      url "https://github.com/xjunior/tapas/releases/download/v2.1.0/tapas-v2.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "cfe043fec95eba64ad51920f9fceedf8b7f7c81fde8c480ce8e1a063f6e30f21"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xjunior/tapas/releases/download/v2.1.0/tapas-v2.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "eda5deab3e4ec658a52bff57242ff46c36eaae7b205e33ef4f619c71be9903cc"
    end
    on_intel do
      url "https://github.com/xjunior/tapas/releases/download/v2.1.0/tapas-v2.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a4936af7c2b342e453775c78c19b1e64a8a177114ffa27eb62907c68f15658e8"
    end
  end

  def install
    bin.install "tapas"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tapas --version")
  end
end
