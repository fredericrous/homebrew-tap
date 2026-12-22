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
  version "0.16.18"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.18/grh-0.16.18-aarch64-apple-darwin.tar.gz"
      sha256 "69d148c5d5ccfe6930282b3fbe4b4b0ccf56466c1449326ce0f6e1b42f577a68"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.18/grh-0.16.18-x86_64-apple-darwin.tar.gz"
      sha256 "6a7816160821ea67b2a6749f3a334bb00c0cd14f0c0f31be73a0e8856f819f15"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.18/grh-0.16.18-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fcba6f1ce8b10dd843863e7d1977ea4e5873a92fbe25a83043be372d85c715bd"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.18/grh-0.16.18-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "59ecaed17fd234375bfe0c9df97ff1399af720e0d1f196ddd59ae59796337c1b"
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
