# Homebrew formula for greencrag (feature-map lint and queries).
#
# Prebuilt binaries rather than a source build, for the same reason greentopo's
# formula gives: the release workflow already produces and checksums them.
#
# Seeded with placeholder checksums. scripts/bump-tap.py in the greencrag
# repository rewrites the version and the four url/sha pairs on each release,
# and asserts it found them. Keep that shape: four pairs, one `version`, no
# other release URL.
class Greencrag < Formula
  desc "Lint and query a repository's features/*.md feature map"
  homepage "https://github.com/greenharness/greencrag"
  version "0.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greencrag/releases/download/v0.0.0/greencrag-0.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    else
      url "https://github.com/greenharness/greencrag/releases/download/v0.0.0/greencrag-0.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greencrag/releases/download/v0.0.0/greencrag-0.0.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    else
      url "https://github.com/greenharness/greencrag/releases/download/v0.0.0/greencrag-0.0.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  def install
    bin.install "greencrag"
  end

  test do
    assert_match "check", shell_output("#{bin}/greencrag --help")
    assert_match version.to_s, shell_output("#{bin}/greencrag --version")
  end
end
