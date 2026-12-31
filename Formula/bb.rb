class Bb < Formula
  desc "blackbear CLI — your life, from the terminal"
  homepage "https://blackbear.app/agents/"
  version "1.15.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://blackbear-releases.nyc3.cdn.digitaloceanspaces.com/cli/v1.15.0/bb-v1.15.0-darwin-arm64.tar.gz"
      sha256 "e4bac667c77a5e2630c0cb8a5eeca332ef3d804c0ee6580920fc2692e6403279"
    else
      url "https://blackbear-releases.nyc3.cdn.digitaloceanspaces.com/cli/v1.15.0/bb-v1.15.0-darwin-arm64.tar.gz"
      sha256 "e4bac667c77a5e2630c0cb8a5eeca332ef3d804c0ee6580920fc2692e6403279"
    end
  end

  on_linux do
    url "https://blackbear-releases.nyc3.cdn.digitaloceanspaces.com/cli/v1.15.0/bb-v1.15.0-linux-amd64.tar.gz"
    sha256 "4d7f0c9afc4f554b152883cf134b250e69eb3d0acee175372cfbeecaadf23f29"
  end

  def install
    bin.install "bb"
  end

  test do
    assert_match "bb", shell_output("#{bin}/bb --version")
  end
end
