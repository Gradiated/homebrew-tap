# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.2.0-alpha.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.3/grad-aarch64-apple-darwin.tar.gz"
      sha256 "a3f77e86615f65de4132a8224ea1377d7bc6bf76d9ca3b99a099d1449d1db609"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.3/grad-x86_64-apple-darwin.tar.gz"
      sha256 "9dcbe01cf7f91f78edc1bb06d5e1bc7bb59e8df6400ecb84b3da18c09e5bbf42"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.3/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "438589df635bbbf78cc59e037d014e7d83274b252da8c993f0002a816d459a94"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.3/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a78c358ef01811e1db6bc8a979223320aae4f6483a06349808f4c9ef7df54842"
    end
  end

  def install
    bin.install "grad"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grad --version")
  end
end
