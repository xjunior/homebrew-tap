class Tapas < Formula
  desc "Pulls a sample out of a MySQL database into a SQL file, keeping every reference intact"
  homepage "https://github.com/xjunior/tapas"
  version "1.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/xjunior/tapas/releases/download/v1.3.0/tapas-v1.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "f787d2dd28179f2ac07ae6db08fbc1eb1f93b074fd519b7a41d6160582167a4e"
    end
    on_intel do
      url "https://github.com/xjunior/tapas/releases/download/v1.3.0/tapas-v1.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "274bb6a72f71b2e2e62b4f7b8272f23ed8a3614ac3766da948b175d8b6475d22"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xjunior/tapas/releases/download/v1.3.0/tapas-v1.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c8af786277ed6c4ee620aed77e9ce4c13075de9165a0cc54c9b6557b301bf5d8"
    end
    on_intel do
      url "https://github.com/xjunior/tapas/releases/download/v1.3.0/tapas-v1.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b1a7d291f661565848205de8eaba367cc1ff2a21bad78e4af6affcf3d94e9853"
    end
  end

  def install
    bin.install "tapas"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tapas --version")
  end
end
