# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.2.0-alpha.21"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.21/grad-aarch64-apple-darwin.tar.gz"
      sha256 "a6d23a49a4fad5f16f2bccd323711932520200d0eb9c0dc6a03d65c5efae7ae5"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.21/grad-x86_64-apple-darwin.tar.gz"
      sha256 "172fe9fe2dd56537fd22cff5c6b91f8438fe7dccff4d671fae731faa9493c18f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.21/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b632f9e4dd8f16cbc657d705d4a3fe682048d79739d81379359a9d1801adc5ef"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.21/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c1e46fa2a903cae547658ada1bcf8ce24f8d78997aa2e69330a394c05f8c4cb3"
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
