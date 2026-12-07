class FavoCli < Formula
  desc "Keep every AI subscription on every computer you own"
  homepage "https://github.com/irwinarruda/favo-cli"
  license "MIT"

  # The release workflow already builds and checksums a binary per target, so
  # the formula installs those rather than compiling on the user's machine.
  # Each release file is one gzipped binary, which Homebrew unpacks by itself.
  on_macos do
    on_arm do
      url "https://github.com/irwinarruda/favo-cli/releases/download/v0.19.0/favo-darwin-arm64.gz"
      sha256 "219ceb17a8b4df28b0f4d2838865e045bfa24b229f615c9126adedc323e08403"
    end

    on_intel do
      url "https://github.com/irwinarruda/favo-cli/releases/download/v0.19.0/favo-darwin-x64.gz"
      sha256 "17057636d7709319ea8bfb1679f29ae8f52add2db6e5419639ab97924d9c756e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/irwinarruda/favo-cli/releases/download/v0.19.0/favo-linux-arm64.gz"
      sha256 "dc824435e6405667ec26cfc341a2ad975ba557d432a00918c110686155753db1"
    end

    on_intel do
      url "https://github.com/irwinarruda/favo-cli/releases/download/v0.19.0/favo-linux-x64.gz"
      sha256 "aa6f9681983384b0c612241e0ff92672a7d824b51e5ed7a994ec12a29090d6ad"
    end
  end

  def install
    bin.install Dir["favo-*"].fetch(0) => "favo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/favo --version")
  end
end
