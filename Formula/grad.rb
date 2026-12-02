# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.2.0-alpha.14"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.14/grad-aarch64-apple-darwin.tar.gz"
      sha256 "751ca27eee985b9bd0f9d7929f81ee1b725fc43d53dc87b8db3a25abad5dfb23"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.14/grad-x86_64-apple-darwin.tar.gz"
      sha256 "14df13dfb58023a2341777166e667121b0defa44b6bac798b3a1d96700255e9a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.14/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "27ddcf3e85545a64d06e9805668fbc9359add5713291ec003d95eda04b074a4c"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.14/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "83178f9b3d2f47bcda7668980b552def867c82a857c4f325a667e5d507f46721"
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
