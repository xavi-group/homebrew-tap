class Bb < Formula
  desc "blackbear CLI — your life, from the terminal"
  homepage "https://blackbear.app/agents/"
  version "1.13.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://blackbear-releases.nyc3.cdn.digitaloceanspaces.com/cli/v1.13.0/bb-v1.13.0-darwin-arm64.tar.gz"
      sha256 "12c02a681d5b775fd8e3c728f2c4f54dbab13fc063f91860949899693297a221"
    else
      url "https://blackbear-releases.nyc3.cdn.digitaloceanspaces.com/cli/v1.13.0/bb-v1.13.0-darwin-arm64.tar.gz"
      sha256 "12c02a681d5b775fd8e3c728f2c4f54dbab13fc063f91860949899693297a221"
    end
  end

  on_linux do
    url "https://blackbear-releases.nyc3.cdn.digitaloceanspaces.com/cli/v1.13.0/bb-v1.13.0-linux-amd64.tar.gz"
    sha256 "ae5d6c4cf49718974a81f37e0740fda4f46f9530cfd83990836b4dc78aa6a548"
  end

  def install
    bin.install "bb"
  end

  test do
    assert_match "bb", shell_output("#{bin}/bb --version")
  end
end
