# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.2.0-alpha.23"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.23/grad-aarch64-apple-darwin.tar.gz"
      sha256 "1eda605feed51bcac0b72fb6be9c3b69bc84d6bc66c8d544c9a8544f2b903984"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.23/grad-x86_64-apple-darwin.tar.gz"
      sha256 "8f6a4808388e5a8e0d643cf81ecfae5d36fb0801efb5c7a88f4914818ea52174"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.23/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f369d9384ca648139f0640cc1fa5c9a8cdc84dbbcc7e15031418c0d9722ef93c"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.23/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d602d424ae91eadcfd2e8b56213d0ebb7c7ec18389a755d17ad4f264beea6c40"
    end
  end

  def install
    bin.install "grad"
    generate_completions_from_executable(bin/"grad", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grad --version")
  end
end
