class Inky < Formula
  desc "Transform email templates into email-safe HTML"
  homepage "https://github.com/foundation/inky"
  version "2.0.0-beta.14"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/foundation/inky/releases/download/v2.0.0-beta.14/inky-aarch64-apple-darwin.tar.gz"
      sha256 "ce94ce519e0bd1137c8009ffff3b13abe4b0a53afb33e0b9b5fa4eeff4b2b67f"
    else
      url "https://github.com/foundation/inky/releases/download/v2.0.0-beta.14/inky-x86_64-apple-darwin.tar.gz"
      sha256 "14315c14486cb3fc7c8fad018a4e39a4bd89bed2e3b6fb2e5983928096b24a27"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/foundation/inky/releases/download/v2.0.0-beta.14/inky-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "62b3274f4edf2bbf9e195e498303653b9345aca58c585d69a9e0865f873e7f8a"
    else
      url "https://github.com/foundation/inky/releases/download/v2.0.0-beta.14/inky-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7a33e7c3dec7f19607cd591925a9152cb16372f17f08ec7f61215d5e78a38451"
    end
  end

  def install
    bin.install "inky"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inky --version")
  end
end
