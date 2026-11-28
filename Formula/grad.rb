# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.2.0-alpha.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.6/grad-aarch64-apple-darwin.tar.gz"
      sha256 "ae95ae6fb1e39541beeac08bf59e40285be9eb152d7328d35a365c2f71125bc1"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.6/grad-x86_64-apple-darwin.tar.gz"
      sha256 "c8b3979b190e2c64b152b1d78cc27455966d9076d72a7d98dc223116135b0b83"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.6/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b28f7557cb4465f8aa4190c7333d9df9262e9dfccd93a2a93cfd26b78a524db2"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.6/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "15d3d1052aed6b2514a3dcb6ff0998a401aa3cc02a401ddb4d365c43b920378e"
    end
  end

  def install
    bin.install "grad"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grad --version")
  end
end
