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
  version "0.1.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greencrag/releases/download/v0.1.2/greencrag-0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "1189f721d390ac3d4e2c79ed6db356a3762702cf0be74d3a64f5336449ef95dc"
    else
      url "https://github.com/greenharness/greencrag/releases/download/v0.1.2/greencrag-0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "03bad8d8dd94ce172e7314ac8df674063f62ba14495e604cf2788040eeb5ed76"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greencrag/releases/download/v0.1.2/greencrag-0.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0bad9b679ab3fe4155e359c0b940a7921b61b6a19d09de540f0953b542a7dcaf"
    else
      url "https://github.com/greenharness/greencrag/releases/download/v0.1.2/greencrag-0.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8b3cfc8e13562cb757b65bffc21eaef365e98521382b56e45427ec58d2cbe407"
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
