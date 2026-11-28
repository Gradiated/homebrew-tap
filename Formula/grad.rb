# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.2.0-alpha.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.7/grad-aarch64-apple-darwin.tar.gz"
      sha256 "7c462797f5bc7670c71ab1edda68df4d380596ac3455990ffaa876f3e24b3c67"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.7/grad-x86_64-apple-darwin.tar.gz"
      sha256 "1254b16b05224f7a46cbf1e4549cd8ea8773f051f818b3b2f192eafd34ec7aef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.7/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "35d0ed7344b8ef672e9a0796988d253ac8f5c999ec196ffbd07c6c1deb978262"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.7/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1e3f408135fbbb002eb514f0ded3e8ddba990a798bf97393672f46f9dd6a9899"
    end
  end

  def install
    bin.install "grad"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grad --version")
  end
end
