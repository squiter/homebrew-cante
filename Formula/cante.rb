class Cante < Formula
  desc "Lyrics overlay for Spotify and macOS Now Playing"
  homepage "https://github.com/squiter/cante"
  url "https://github.com/squiter/cante/releases/download/v0.5.3/cante-v0.5.3-macos-arm64.tar.gz"
  version "0.5.3"
  sha256 "77f5cf574265715db21816a631f095f4e4dab2b38d35eae155d5b120a2d84fed"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "cante", "cante-overlay", "cante-spotify", "cante-now-playing", "cante-lyrics"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/cante --help")
  end
end
