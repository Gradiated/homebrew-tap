# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.8.0"
  license all_of: ["MIT", "BSD-3-Clause"]

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.8.0/grad-aarch64-apple-darwin.tar.gz"
      sha256 "f99f8baef1462fc2202e4bd7b8745a3d8eeabd18ae5acff90d5e14029b1e90ef"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.8.0/grad-x86_64-apple-darwin.tar.gz"
      sha256 "063da80a2a518c97ed02c0fa016895a1b3856f0a4d509707680b3e9f9b0a9b2c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.8.0/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e3ca7b669f05195595ca4d7dc10a92b2be15ca09e67b9f5f127914762934358b"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.8.0/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3fa28dba2d44a4055bc47227db29a5bd1414c318841df178fcd31029c4c121ef"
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
