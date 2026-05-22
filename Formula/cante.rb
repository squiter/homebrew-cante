class Cante < Formula
  desc "Lyrics overlay for Spotify and macOS Now Playing"
  homepage "https://github.com/squiter/cante"
  url "https://github.com/squiter/cante/releases/download/v0.4.0/cante-v0.4.0-macos-arm64.tar.gz"
  version "0.4.0"
  sha256 "fe31f62742a7ef0a95533c359e85ad889f40e26d08fc5e9aed88c5294deb59e9"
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
