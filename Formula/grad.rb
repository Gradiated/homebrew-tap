# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.6.0"
  license all_of: ["MIT", "BSD-3-Clause"]

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.6.0/grad-aarch64-apple-darwin.tar.gz"
      sha256 "36e3043f7d2214b0dbded874d2ccb5949528a13681b28fbac7d9133bdce1faaf"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.6.0/grad-x86_64-apple-darwin.tar.gz"
      sha256 "9b5231727ea0194183ae42b70ce324eeda52bf06b6569d8fbdbbe77cf28d67c6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.6.0/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1e8bc01bf1d32d4842aa9fede28ae5a76ef0dc5e9cfd83157888cba18c514336"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.6.0/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5147e0f76b1878c2114df8361153fef46f9ef806e7635c71e800647389e96141"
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
