class Tapas < Formula
  desc "Pulls a sample out of a MySQL database into a SQL file, keeping every reference intact"
  homepage "https://github.com/xjunior/tapas"
  version "2.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/xjunior/tapas/releases/download/v2.0.0/tapas-v2.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "6f0db17241c8178234272257a12554459c12277495697a3b8c70f10987ff949e"
    end
    on_intel do
      url "https://github.com/xjunior/tapas/releases/download/v2.0.0/tapas-v2.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "fe38a334b6a1c63d561907f6efe5913b1972eb93b9e0170851fe334ec891a517"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xjunior/tapas/releases/download/v2.0.0/tapas-v2.0.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1e78a18f6698f91830fc8272feae885c6072279730c0a4b9aadd8ed92db21a67"
    end
    on_intel do
      url "https://github.com/xjunior/tapas/releases/download/v2.0.0/tapas-v2.0.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "89377c51b5274b8349b5d32dd281b13ba118fd5c5557d579f2416313fac0fe69"
    end
  end

  def install
    bin.install "tapas"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tapas --version")
  end
end
