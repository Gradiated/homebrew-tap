# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.2.0-alpha.19"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.19/grad-aarch64-apple-darwin.tar.gz"
      sha256 "9e47bd1af54e695283cde8afe18baed76e67bfc35e01522160e55b90e92d6469"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.19/grad-x86_64-apple-darwin.tar.gz"
      sha256 "79046a8df424d4baa102bdf734388097102b2ac20567898a2ccca0d6ef44272e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.19/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c43a4262312a915e4e28a07dcbbaf1912e0107c2e91ccf88799dabdef8f54599"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.19/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6f0e082d9ae4c1ad73fe1c7ea2bcc46efe52a5d0cced40849bd6d6af6db9c937"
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
