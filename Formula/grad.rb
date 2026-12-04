# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.2.0-alpha.20"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.20/grad-aarch64-apple-darwin.tar.gz"
      sha256 "fc69b43220f1ea1fce7831415a9f58e0e5d8c81526368811d0b8222a84445a22"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.20/grad-x86_64-apple-darwin.tar.gz"
      sha256 "bbea2ef3923ea5f9e8c149e1a61b03ddeb1a921aea4d3972c1f0cabf0cdd9be9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.20/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4d73bad5361a727b79b9fc2a1c19681984c410922e14cc8aaa87995e1326903c"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.20/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "57fb9e03636f045f9878b5c7b033d9964ff9bfa52ac22eb3a90f6def4aac6444"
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
