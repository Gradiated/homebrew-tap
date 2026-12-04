# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.2.0-alpha.22"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.22/grad-aarch64-apple-darwin.tar.gz"
      sha256 "d9c8edc60a96e5380a5ab3b8932ee495fd06079e072e2b536a526a0f1a642e63"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.22/grad-x86_64-apple-darwin.tar.gz"
      sha256 "120be580d13d4ad9400a87308b6ea930f468c888456ae1e5fbd3e8a321e2d24b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.22/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5492d827655a5e7553205cabb7968a0e49601688879ad98e4bba26a66012fd68"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.22/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "88955e56c5954de06a09ef168b6b5b974ed865d36cfcd7c67059fc3c2c48236e"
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
