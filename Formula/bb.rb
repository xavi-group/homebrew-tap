class Bb < Formula
  desc "blackbear CLI — your life, from the terminal"
  homepage "https://blackbear.app/agents/"
  version "1.14.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://blackbear-releases.nyc3.cdn.digitaloceanspaces.com/cli/v1.14.0/bb-v1.14.0-darwin-arm64.tar.gz"
      sha256 "480300571ee9b63e104f32e795f89e124a9e40c6129c5bb3e46bb4928b863cee"
    else
      url "https://blackbear-releases.nyc3.cdn.digitaloceanspaces.com/cli/v1.14.0/bb-v1.14.0-darwin-arm64.tar.gz"
      sha256 "480300571ee9b63e104f32e795f89e124a9e40c6129c5bb3e46bb4928b863cee"
    end
  end

  on_linux do
    url "https://blackbear-releases.nyc3.cdn.digitaloceanspaces.com/cli/v1.14.0/bb-v1.14.0-linux-amd64.tar.gz"
    sha256 "dc4f597d6b823b613b253b0eeed2efc3758cf0ba6855f522d1fe625fba551fe6"
  end

  def install
    bin.install "bb"
  end

  test do
    assert_match "bb", shell_output("#{bin}/bb --version")
  end
end
