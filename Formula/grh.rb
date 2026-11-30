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
  version "0.16.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.8/grh-0.16.8-aarch64-apple-darwin.tar.gz"
      sha256 "facd5ef6893d0c7c11cec73418349355e535429752c8dd1fb61631b58e4255e1"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.8/grh-0.16.8-x86_64-apple-darwin.tar.gz"
      sha256 "6c30464824d41c96a0419ab43c9d6fce667544edcce8fee7e782a56b8735e086"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.8/grh-0.16.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fb82b261e459d560bfbfa62a50a5a1223854894b6de9ab5dc518c635fe3bb958"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.8/grh-0.16.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d1569e9634df098e09d9cbc0662ced701f00e0ac1abf6668be3a1523e56882a5"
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
