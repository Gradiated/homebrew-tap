# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.2.0-alpha.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.9/grad-aarch64-apple-darwin.tar.gz"
      sha256 "d89f7ae50b725dbe9deac789f2459ea56f8a4947bdc28e7aaf20595e056bc1d4"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.9/grad-x86_64-apple-darwin.tar.gz"
      sha256 "d21cd2875a7ba453a2839131150aaa52a3f1fb52264eae33281723b8106cd31b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.9/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c48522bb4a4870471ea828a8dc354b46670b8a1ae2a4afcdd8530eacfb7e9e13"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.9/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c3229a8deb42d9394a71b2b5fa24b30696f571894248d49931fd11556df569c0"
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
