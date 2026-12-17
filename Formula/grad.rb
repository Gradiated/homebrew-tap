# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.5.1"
  license all_of: ["MIT", "BSD-3-Clause"]

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.5.1/grad-aarch64-apple-darwin.tar.gz"
      sha256 "4c9253b7e8abc6ce15c8234e9e27496d164c56cf24df802ed448907d46f9d0ad"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.5.1/grad-x86_64-apple-darwin.tar.gz"
      sha256 "12e5c151abcfdc85f8d952807d773e1cdb824baeb8003acf71ae43dda3fef889"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.5.1/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b5c80f664dd4f722e01c196a1b0ce57af8d4fed6d5c1e64361083199603b9e02"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.5.1/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5ac0217bf9666b20715f94f6658be1ec9a42a1a6be51e861b5f2cbcfd7d227c8"
    end
  end

  def install
    bin.install "grad", "grad-server", "grad-valkey-server"
    prefix.install "VALKEY-LICENSES.txt"
    generate_completions_from_executable(bin/"grad", "completion")
  end

  test do
    assert_match "Valkey server", shell_output("#{bin}/grad-valkey-server --version")
    assert_match version.to_s, shell_output("#{bin}/grad --version")
  end
end
