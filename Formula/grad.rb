# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.2.0-alpha.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.12/grad-aarch64-apple-darwin.tar.gz"
      sha256 "95d120e17ee023046317d1430e304d5bd70c90e9820f97aef3423634e075ed97"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.12/grad-x86_64-apple-darwin.tar.gz"
      sha256 "984219ce5afdcb898ffecd955fb0cf81e45b2d0b77707118cb21edafa448d31d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.12/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "44e77ba22a8a65134a90951881dd3c59a9ddf1fa09a4ac7413b48b3a6ad43a29"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.12/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "be9616f1753b73d868f66cfdf089c30f8d7de30cacff4ce8037c6b437fcdbd9c"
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
