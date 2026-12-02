# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.2.0-alpha.17"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.17/grad-aarch64-apple-darwin.tar.gz"
      sha256 "2180a62e055079c52ce3c113cd286f15cff72dba685de9d2e5a8c19ff6ef0271"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.17/grad-x86_64-apple-darwin.tar.gz"
      sha256 "998ec9f023d35164c73a4ad7ca7edc48d41e3e5ae0f56a51851a441a0de1cbb9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.17/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "809e5d8bbdae72132e302cffff9ec865001f7c55e28359f21b5ad30b98b616b5"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.17/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0f9fc46b52b34408db35ddd8ee7d2b2e90d9bcca0fe54a1617435f7c8634ed43"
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
