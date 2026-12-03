class Bb < Formula
  desc "blackbear CLI — your life, from the terminal"
  homepage "https://blackbear.app/agents/"
  version "1.12.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://blackbear-releases.nyc3.cdn.digitaloceanspaces.com/cli/v1.12.0/bb-v1.12.0-darwin-arm64.tar.gz"
      sha256 "d93e80e5c60abaf8b69f8af7f86ef7b30c1ce0a206bf3794cd298f3e526f0677"
    else
      url "https://blackbear-releases.nyc3.cdn.digitaloceanspaces.com/cli/v1.12.0/bb-v1.12.0-darwin-arm64.tar.gz"
      sha256 "d93e80e5c60abaf8b69f8af7f86ef7b30c1ce0a206bf3794cd298f3e526f0677"
    end
  end

  on_linux do
    url "https://blackbear-releases.nyc3.cdn.digitaloceanspaces.com/cli/v1.12.0/bb-v1.12.0-linux-amd64.tar.gz"
    sha256 "4f767a6456859316045b081eb9f99678ee26f2251c9e6950b59c1e6964106d7e"
  end

  def install
    bin.install "bb"
  end

  test do
    assert_match "bb", shell_output("#{bin}/bb --version")
  end
end
