class Tapas < Formula
  desc "Pulls a sample out of a MySQL database into a SQL file, keeping every reference intact"
  homepage "https://github.com/xjunior/tapas"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/xjunior/tapas/releases/download/v1.1.0/tapas-v1.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "2ae13f3eec4cb70504e06549c3efab3180a7ee5b4ed2faacc6607b29415299a9"
    end
    on_intel do
      url "https://github.com/xjunior/tapas/releases/download/v1.1.0/tapas-v1.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "29c7362f1a23c713794cd89fb515260158bc941686db19682c87a40e17f5a0c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xjunior/tapas/releases/download/v1.1.0/tapas-v1.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0600c8852b12112003df37e0a0093f14b853fa551f117a5a1a0dfd2524857152"
    end
    on_intel do
      url "https://github.com/xjunior/tapas/releases/download/v1.1.0/tapas-v1.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "43b3ce7b341f79b68ad9badca51d0eefb11d177c7e47c4a482ebaa061cd2a5cf"
    end
  end

  def install
    bin.install "tapas"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tapas --version")
  end
end
