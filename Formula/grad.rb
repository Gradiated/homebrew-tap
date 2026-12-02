# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.2.0-alpha.13"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.13/grad-aarch64-apple-darwin.tar.gz"
      sha256 "1579b77dddd7e3028c988a212da67825d9a2962cfc5be5b0b560441921cf8cb7"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.13/grad-x86_64-apple-darwin.tar.gz"
      sha256 "da8abdfef8f9476d023831b294f767fa34fd7d958479825823c6686f4af6708b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.13/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9d74d9abd9d2b3db28a6a2fd1374d15936982a7172b8ec02bebacd1cd14c53f8"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.13/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c22b9f596fb19bf7c6f40d798f84178f3479c84e6c97ca62011fe5ea28997e27"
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
