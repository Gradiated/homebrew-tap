# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.3.0/grad-aarch64-apple-darwin.tar.gz"
      sha256 "521117918157a553a7e162d44da227f8cf0021af57bde5ffd5084bd637c1bb81"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.3.0/grad-x86_64-apple-darwin.tar.gz"
      sha256 "da0cc0b0de9d4569208ffbbabaddf644934c4563eaee4bd15761ae84bcf6e570"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.3.0/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e6799b48b8947142711a4e9592e240b981c9b4d24fdaef10b33d9e79d5d648a6"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.3.0/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "55f4135e36176ff77a9221fd7e457e02e4b8da399f933148b76428239828e200"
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
