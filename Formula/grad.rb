# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.5.0"
  license all_of: ["MIT", "BSD-3-Clause"]

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.5.0/grad-aarch64-apple-darwin.tar.gz"
      sha256 "1086e5a0aa719738c21b8ff08be5ec5f28fbca81b3833d21ff08f42e367b55bf"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.5.0/grad-x86_64-apple-darwin.tar.gz"
      sha256 "a71870af703eca50cda18d833448b0af7e29aa29323406f1932a7ba6a9067aaf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.5.0/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8e8be605c07b5e46e6feb30f244731c67c77adc8bec35ebee8e865aa614d0ce8"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.5.0/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "92b2a16e34e02c290ef42947a223c7241978a0ef7dc6eb90a8c67a359e113648"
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
