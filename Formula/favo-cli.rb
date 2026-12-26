class FavoCli < Formula
  desc "Keep every AI subscription on every computer you own"
  homepage "https://github.com/irwinarruda/favo-cli"
  license "MIT"

  # The release workflow already builds and checksums a binary per target, so
  # the formula installs those rather than compiling on the user's machine.
  # Each release file is one gzipped binary, which Homebrew unpacks by itself.
  on_macos do
    on_arm do
      url "https://github.com/irwinarruda/favo-cli/releases/download/v0.22.0/favo-darwin-arm64.gz"
      sha256 "53e0f658ff8503c8547146744969ebe47ef21dbf1d0487f50a242fb4d24869cd"
    end

    on_intel do
      url "https://github.com/irwinarruda/favo-cli/releases/download/v0.22.0/favo-darwin-x64.gz"
      sha256 "fb0247c1034a194861b299f34e9ef33c7b6be412287dc628c3c6aef555cb3685"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/irwinarruda/favo-cli/releases/download/v0.22.0/favo-linux-arm64.gz"
      sha256 "9d7f57d405b75519b69876487342a7c16b57ab8005a490bbd17db0e17b34521d"
    end

    on_intel do
      url "https://github.com/irwinarruda/favo-cli/releases/download/v0.22.0/favo-linux-x64.gz"
      sha256 "0d0ac3c4d33aaefe0c7fd54f0c3581d38dca555bc74035adefce214667616a90"
    end
  end

  def install
    bin.install Dir["favo-*"].fetch(0) => "favo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/favo --version")
  end
end
