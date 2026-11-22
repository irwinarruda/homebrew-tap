class FavoCli < Formula
  desc "Keep every AI subscription on every computer you own"
  homepage "https://github.com/irwinarruda/favo-cli"
  license "MIT"

  # The release workflow already builds and checksums a binary per target, so
  # the formula installs those rather than compiling on the user's machine.
  # Each release file is one gzipped binary, which Homebrew unpacks by itself.
  on_macos do
    on_arm do
      url "https://github.com/irwinarruda/favo-cli/releases/download/v0.17.0/favo-darwin-arm64.gz"
      sha256 "d652a4e5207454e9bab5fb5d478f0b1dacadb6ae2b29b3e8257b954b9573ad10"
    end

    on_intel do
      url "https://github.com/irwinarruda/favo-cli/releases/download/v0.17.0/favo-darwin-x64.gz"
      sha256 "9c3e403bb5a4ee5f8d02e9f65f09d73860598fd187e43e14c5edc8fa3c829eb6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/irwinarruda/favo-cli/releases/download/v0.17.0/favo-linux-arm64.gz"
      sha256 "c310de0a11a256affab8fa65378149594f529ec2a43013afa7a914a191313f86"
    end

    on_intel do
      url "https://github.com/irwinarruda/favo-cli/releases/download/v0.17.0/favo-linux-x64.gz"
      sha256 "ab07cf4a584f84d4eba2c181cd46919b208fcac3b85f73edfda28695f633cf9b"
    end
  end

  def install
    bin.install Dir["favo-*"].fetch(0) => "favo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/favo --version")
  end
end
