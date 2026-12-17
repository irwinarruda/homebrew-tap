class FavoCli < Formula
  desc "Keep every AI subscription on every computer you own"
  homepage "https://github.com/irwinarruda/favo-cli"
  license "MIT"

  # The release workflow already builds and checksums a binary per target, so
  # the formula installs those rather than compiling on the user's machine.
  # Each release file is one gzipped binary, which Homebrew unpacks by itself.
  on_macos do
    on_arm do
      url "https://github.com/irwinarruda/favo-cli/releases/download/v0.19.1/favo-darwin-arm64.gz"
      sha256 "168b16f053c84635308ca1ecaaad16e59cc253f60cd20f8a402d9c384735e1fc"
    end

    on_intel do
      url "https://github.com/irwinarruda/favo-cli/releases/download/v0.19.1/favo-darwin-x64.gz"
      sha256 "868181323cee1c6de9ce17739f3255692ac0674013703e165c295911e757352b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/irwinarruda/favo-cli/releases/download/v0.19.1/favo-linux-arm64.gz"
      sha256 "307e25357c0f7c32c3a9945aeb1ecca53b66e3d260c4d6163bc84db4bed6deca"
    end

    on_intel do
      url "https://github.com/irwinarruda/favo-cli/releases/download/v0.19.1/favo-linux-x64.gz"
      sha256 "27d409d57a208e5b1ca9ab72ae932f759558e518635e181dd42954891f633348"
    end
  end

  def install
    bin.install Dir["favo-*"].fetch(0) => "favo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/favo --version")
  end
end
