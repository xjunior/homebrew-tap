class Tapas < Formula
  desc "Pulls a sample out of a MySQL database into a SQL file, keeping every reference intact"
  homepage "https://github.com/xjunior/tapas"
  version "3.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/xjunior/tapas/releases/download/v3.0.2/tapas-v3.0.2-aarch64-apple-darwin.tar.gz"
      sha256 "011fc9e6026987b5788e5fd1dd788c90e06a40441ec565863da502042601629b"
    end
    on_intel do
      url "https://github.com/xjunior/tapas/releases/download/v3.0.2/tapas-v3.0.2-x86_64-apple-darwin.tar.gz"
      sha256 "96e8ac2325091082da3b91cf3f05312ed1289a22b679f5399463b6ba06317791"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xjunior/tapas/releases/download/v3.0.2/tapas-v3.0.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "01a19659155ce8eebfbd67a2f8c8dbb8c19324db6960ca82d44e774357683f6d"
    end
    on_intel do
      url "https://github.com/xjunior/tapas/releases/download/v3.0.2/tapas-v3.0.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4b066f284858a1c41fc80ddbf9c148ece6b3d8542486841eb568516dbb4d327a"
    end
  end

  def install
    bin.install "tapas"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tapas --version")
  end
end
