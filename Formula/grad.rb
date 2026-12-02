# Updated by the release workflow in Gradiated/grad. Edit there, not here.
class Grad < Formula
  desc "CLI for grad: train, evaluate and ship small task-specific models"
  homepage "https://github.com/Gradiated/grad"
  version "0.2.0-alpha.15"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.15/grad-aarch64-apple-darwin.tar.gz"
      sha256 "1b441ea72f72d79595a8e17fe2babfaa93f4525fbc5bd96a7002535cef948cf7"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.15/grad-x86_64-apple-darwin.tar.gz"
      sha256 "c7a470cf60509354a134b238aed46d53a905c5f2b4b6b9338bee37480fe6cfb1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.15/grad-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a735f89b7c259a4acb9b03019650c71b2883ea098c3ce04b65a394725ae01adc"
    end
    on_intel do
      url "https://github.com/Gradiated/grad/releases/download/v0.2.0-alpha.15/grad-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1a60c7b44c6bba91df5508d763f47f77fba24d792c44616c56ac80f214bedd22"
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
