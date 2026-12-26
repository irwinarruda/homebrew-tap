class FavoCli < Formula
  desc "Keep every AI subscription on every computer you own"
  homepage "https://github.com/irwinarruda/favo-cli"
  license "MIT"

  # The release workflow already builds and checksums a binary per target, so
  # the formula installs those rather than compiling on the user's machine.
  # Each release file is one gzipped binary, which Homebrew unpacks by itself.
  on_macos do
    on_arm do
      url "https://github.com/irwinarruda/favo-cli/releases/download/v0.23.0/favo-darwin-arm64.gz"
      sha256 "849d72ef878e1750480181494f896563395376ea2dcc474a63bfa7e8522691b3"
    end

    on_intel do
      url "https://github.com/irwinarruda/favo-cli/releases/download/v0.23.0/favo-darwin-x64.gz"
      sha256 "6874629ddfd55692a86f6511e88e0b9ba678e190c120a56d117563db34e9f4b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/irwinarruda/favo-cli/releases/download/v0.23.0/favo-linux-arm64.gz"
      sha256 "d5d7b29ee6e585833e65a85dd02a0ae106677c72d8147d66e602b29d3ee595ea"
    end

    on_intel do
      url "https://github.com/irwinarruda/favo-cli/releases/download/v0.23.0/favo-linux-x64.gz"
      sha256 "46b15329d0e61c0a34332ea6efaa913a84e586ddae61d6801339e7b5c7f406a2"
    end
  end

  def install
    bin.install Dir["favo-*"].fetch(0) => "favo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/favo --version")
  end
end
