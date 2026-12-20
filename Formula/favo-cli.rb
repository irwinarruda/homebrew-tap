class FavoCli < Formula
  desc "Keep every AI subscription on every computer you own"
  homepage "https://github.com/irwinarruda/favo-cli"
  license "MIT"

  # The release workflow already builds and checksums a binary per target, so
  # the formula installs those rather than compiling on the user's machine.
  # Each release file is one gzipped binary, which Homebrew unpacks by itself.
  on_macos do
    on_arm do
      url "https://github.com/irwinarruda/favo-cli/releases/download/v0.20.0/favo-darwin-arm64.gz"
      sha256 "960d4d846fcd65c1be9171fd5134e2b4d20bcce8361093690a489aaf81207f22"
    end

    on_intel do
      url "https://github.com/irwinarruda/favo-cli/releases/download/v0.20.0/favo-darwin-x64.gz"
      sha256 "084253fb9da0a9716cde90b5eee70abd419e78cbd799847134e64df5b9808be9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/irwinarruda/favo-cli/releases/download/v0.20.0/favo-linux-arm64.gz"
      sha256 "d372ac0bae7390937540a0eba1cd4884ffce49989a27d73011406a0a2a35244d"
    end

    on_intel do
      url "https://github.com/irwinarruda/favo-cli/releases/download/v0.20.0/favo-linux-x64.gz"
      sha256 "c02a3e857873399f23bd5b24859582f295c998971bb43f8953c1681b758bfef4"
    end
  end

  def install
    bin.install Dir["favo-*"].fetch(0) => "favo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/favo --version")
  end
end
