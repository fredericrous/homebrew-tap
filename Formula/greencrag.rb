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
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greencrag/releases/download/v0.1.0/greencrag-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "c0ff5d2d283d83c0226660e91505982c772e814ccdd31c32ec8e1c00300f84e3"
    else
      url "https://github.com/greenharness/greencrag/releases/download/v0.1.0/greencrag-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "fea323dec1b655c543697b5be8ee77a49697e6f698a812f2ff7b20c9feff6c38"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greencrag/releases/download/v0.1.0/greencrag-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7196a307e7d3269ce544a997af3cfca946293c7fa3865f88dda085883aa79b44"
    else
      url "https://github.com/greenharness/greencrag/releases/download/v0.1.0/greencrag-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "46f21b84e37468c330649f2d3db5dcebf3076facb94deb371c2cf05e1c2c5a55"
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
