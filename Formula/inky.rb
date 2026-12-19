class Inky < Formula
  desc "Transform email templates into email-safe HTML"
  homepage "https://github.com/foundation/inky"
  version "2.0.0-beta.11"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/foundation/inky/releases/download/v2.0.0-beta.11/inky-aarch64-apple-darwin.tar.gz"
      sha256 "af7f96c8e9ad17787b29f73b3414ebe57dd5fbf018b95c07a397f661b6768067"
    else
      url "https://github.com/foundation/inky/releases/download/v2.0.0-beta.11/inky-x86_64-apple-darwin.tar.gz"
      sha256 "1096373e416200c5dbbac156645a220d8ed868c6d68324de985dc0fd53181f8b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/foundation/inky/releases/download/v2.0.0-beta.11/inky-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "859ed94851e48700e7618829540900d825ec57822ef6ac5aac8464bc22583a4a"
    else
      url "https://github.com/foundation/inky/releases/download/v2.0.0-beta.11/inky-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7a29d8a3893d8af4715d5eeda91cfbf53b8fcb7d921f109fb337ecf054503c10"
    end
  end

  def install
    bin.install "inky"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inky --version")
  end
end
