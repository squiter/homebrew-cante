class Cante < Formula
  desc "Spotify lyrics overlay for macOS"
  homepage "https://github.com/squiter/cante"
  url "https://github.com/squiter/cante/releases/download/v0.3.2/cante-v0.3.2-macos-arm64.tar.gz"
  version "0.3.2"
  sha256 "7f25a93a76a40dc9dd004adf80dfd74f1f5ab8274436b8277915e4d70f618015"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "cante", "cante-overlay", "cante-spotify", "cante-lyrics"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/cante --help")
  end
end
