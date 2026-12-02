# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.2.0-alpha.16"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.16/grad-aarch64-apple-darwin.tar.gz"
      sha256 "0f8ebfa7459eeed84990877acb17b5ba87d35379fa65f861de6c37af9c4eca96"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.16/grad-x86_64-apple-darwin.tar.gz"
      sha256 "4bdcc84a13568e5569b6336de53d9a08f53e911a8fb29f22dac43f3f4507f177"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.16/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1aa013cd91b6655660264fbfd41294fd200170b70ee80d6610b2c6dde69e1956"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.16/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7edaa817e2fe030d67578aeec36dc826abf432d7aeac5bdb492b0d418195969a"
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
