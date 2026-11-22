class FavoCli < Formula
  desc "Keep every AI subscription on every computer you own"
  homepage "https://github.com/irwinarruda/favo-cli"
  license "MIT"

  # The release workflow already builds and checksums a binary per target, so
  # the formula installs those rather than compiling on the user's machine.
  # Each release file is one gzipped binary, which Homebrew unpacks by itself.
  on_macos do
    on_arm do
      url "https://github.com/irwinarruda/favo-cli/releases/download/v0.18.0/favo-darwin-arm64.gz"
      sha256 "8360f6fc2086a83bd509a0e42bab7490ebdd0eff81cf5d704edb157437e60ef2"
    end

    on_intel do
      url "https://github.com/irwinarruda/favo-cli/releases/download/v0.18.0/favo-darwin-x64.gz"
      sha256 "41ce29d1f5c338983903f68f89937ec1588ea2a58ea32d8704dbf7f628680c54"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/irwinarruda/favo-cli/releases/download/v0.18.0/favo-linux-arm64.gz"
      sha256 "0772407047a1fb0559988dfd66e56e1857763a496ea4c1a2b4ffe2f7b93368ef"
    end

    on_intel do
      url "https://github.com/irwinarruda/favo-cli/releases/download/v0.18.0/favo-linux-x64.gz"
      sha256 "15cfedf231aca7908020437f560d5d131ed54ad711014b65882ee2498b098624"
    end
  end

  def install
    bin.install Dir["favo-*"].fetch(0) => "favo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/favo --version")
  end
end
