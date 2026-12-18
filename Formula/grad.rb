# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.7.0"
  license all_of: ["MIT", "BSD-3-Clause"]

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.7.0/grad-aarch64-apple-darwin.tar.gz"
      sha256 "5708c73ea4fef1c1dd7a98bbab1dc4ed3043bf5e45a41d888f47ae103a639eef"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.7.0/grad-x86_64-apple-darwin.tar.gz"
      sha256 "ddd5e53a3c9a286627c376703562932031c18ab7bd2b79157aa0a02e2e89e0aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.7.0/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "eb06fe728bcbe01d9fff722fc7e70e2328deb6760907d37f4308ac3c139e97cc"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.7.0/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e96340cbebe99dad017ee50d2c32d2782c756b3c58b068d7e01b596028b073fc"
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
