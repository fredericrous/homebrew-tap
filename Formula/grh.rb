# Homebrew formula for grh, the Green Harness installer.
#
# Prebuilt binaries rather than a source build, for the same reason the other
# formulae here give: the release workflow already builds, checksums and
# attests them. The sha256 values below are the ones published in SHA256SUMS.
#
# Keep the shape the bump scripts assert: four url/sha pairs, one `version`.
class Grh < Formula
  desc "Install, audit and remove the Green Harness parts"
  homepage "https://github.com/greenharness/grh"
  version "0.16.21"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.21/grh-0.16.21-aarch64-apple-darwin.tar.gz"
      sha256 "d41ae6e9b80fd57d2869f9ad9a1a6c089dd791abe2ea84842e857d5626af623f"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.21/grh-0.16.21-x86_64-apple-darwin.tar.gz"
      sha256 "1dba6d9bd114688f9e211729429f5bf9bde97e382b7ae1a32336b7c8a1d02081"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.21/grh-0.16.21-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1d33bb740f97229ed242b2488acc7a3a6952cdb3d0d1a51980a4ae3156b87977"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.21/grh-0.16.21-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ac2dc5d2042b62a6fc6dc38ff7dd8617244c6a4e93ff27123d9e378054fec3c9"
    end
  end

  def install
    bin.install "grh"
  end

  def caveats
    <<~EOS
      grh installs nothing until you ask, and shows its plan first:

        grh audit                          what fits this repository
        grh install                        pick the parts in a checklist
        grh install greengate greenbelay   or name them
        grh install --all --repo           or every part but the experiments
        grh uninstall                      take every part back out
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grh --version")
  end
end
