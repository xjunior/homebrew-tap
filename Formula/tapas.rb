class Tapas < Formula
  desc "Pulls a sample out of a MySQL database into a SQL file, keeping every reference intact"
  homepage "https://github.com/xjunior/tapas"
  version "1.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/xjunior/tapas/releases/download/v1.7.0/tapas-v1.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "395e61553005ca16bb618fa74425980a7361e17040c4ee66e97549d903fffa4e"
    end
    on_intel do
      url "https://github.com/xjunior/tapas/releases/download/v1.7.0/tapas-v1.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "f6652eff0efc2c6ae5dcd60b8b23ad97b264dafe456e1db73e5ea033e6c8a030"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xjunior/tapas/releases/download/v1.7.0/tapas-v1.7.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "25437b864895688da7332cf01c8cb618979634f001e07e3aaec2fcae36671ee5"
    end
    on_intel do
      url "https://github.com/xjunior/tapas/releases/download/v1.7.0/tapas-v1.7.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cdd6e373c5c732a5e57d148f969a220029658a5177486d24d7f2df87a7ec2604"
    end
  end

  def install
    bin.install "tapas"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tapas --version")
  end
end
