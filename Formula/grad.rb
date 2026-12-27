# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.11.0"
  license all_of: ["MIT", "BSD-3-Clause"]

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.11.0/grad-aarch64-apple-darwin.tar.gz"
      sha256 "88c1ca7941c9b2c18dc6363a61ac16c53e1ce085a76f9e176d94dadfc2307edd"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.11.0/grad-x86_64-apple-darwin.tar.gz"
      sha256 "6d5cd6d2b4112ad11211eb70ffc34ba7826502792042a52a9cbac136e78f1403"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.11.0/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a756f4c2ae00c9427d5fb0d19e12cd2b6f05ebed92945999138bc5f6ea195775"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.11.0/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2e533f37ce7e49fcddf2e3dc7ccf4ec13bc80b2ba84737cc3b1907c3abc9cf89"
    end
  end

  def install
    bin.install "grad", "grad-server"
    bin.install "grad-mlx", "mlx.metallib" if File.exist?("grad-mlx")
    generate_completions_from_executable(bin/"grad", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grad --version")
  end
end
