class FavoCli < Formula
  desc "Keep every AI subscription on every computer you own"
  homepage "https://github.com/irwinarruda/favo-cli"
  license "MIT"

  # The release workflow already builds and checksums a binary per target, so
  # the formula installs those rather than compiling on the user's machine.
  # Each release file is one gzipped binary, which Homebrew unpacks by itself.
  on_macos do
    on_arm do
      url "https://github.com/irwinarruda/favo-cli/releases/download/v0.21.0/favo-darwin-arm64.gz"
      sha256 "934fcf761e36605a6fc1aa99f2c8f2e6dd939b738451c2085fd8214b7d93b443"
    end

    on_intel do
      url "https://github.com/irwinarruda/favo-cli/releases/download/v0.21.0/favo-darwin-x64.gz"
      sha256 "b33762d82584f77b5f64373c95d542785077b7590652cb4e2689298d922ff0e8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/irwinarruda/favo-cli/releases/download/v0.21.0/favo-linux-arm64.gz"
      sha256 "3da694307acfd4503c03bb0fa71be495e4990ed2e8ec8daa82a96288e556c1dd"
    end

    on_intel do
      url "https://github.com/irwinarruda/favo-cli/releases/download/v0.21.0/favo-linux-x64.gz"
      sha256 "e46a5ae0cae3ce611e0b24fe31fe7970e4908924c8a1bb135d6895b00034221e"
    end
  end

  def install
    bin.install Dir["favo-*"].fetch(0) => "favo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/favo --version")
  end
end
