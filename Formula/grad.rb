# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.2.0-alpha.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.10/grad-aarch64-apple-darwin.tar.gz"
      sha256 "01db3e92e92bf43a90d4bd60cf05dfe96f09ac664341b8a6a5dc7e62a568aa96"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.10/grad-x86_64-apple-darwin.tar.gz"
      sha256 "dd27e2ab27a7e9af7fbdca7ecb48b22a12b3e69bfdd2547f1666cca3d8513633"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.10/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c81b33317dd43b6c53b1081822cb9f3bca43cb754ec65935ae1a485af97eeb73"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.10/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7b2c6e0a0fe6d40767d688959ed2e9f29006873b052f9d71d071b4f6f663080c"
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
