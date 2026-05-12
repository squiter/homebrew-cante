class Cante < Formula
  desc "Spotify lyrics overlay for macOS"
  homepage "https://github.com/squiter/cante"
  url "https://github.com/squiter/cante/releases/download/v0.3.1/cante-v0.3.1-macos-arm64.tar.gz"
  version "0.3.1"
  sha256 "08c34bdbbacdf7ab0eec9b1fced49a81449dd992a281a350759493e6e610f710"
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
