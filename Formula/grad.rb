# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.5.2"
  license all_of: ["MIT", "BSD-3-Clause"]

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.5.2/grad-aarch64-apple-darwin.tar.gz"
      sha256 "4ebd2c175bd56bde6f80682d4eca0c2f39b1bcfc3119dc041eba8a1b269a84a6"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.5.2/grad-x86_64-apple-darwin.tar.gz"
      sha256 "8705494fa8a94e6853cc18228eb7e0ca88b8495585d0e138a4486ca229dcfcdc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.5.2/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "85dc9a0e3cac2211825d9c8f3c4b99bfc069e744fe0cb9657f30681fd2240fb6"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.5.2/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "299580fa8c01d028d6141dff81d4611666892368899b075ebe18d023109f5f2f"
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
