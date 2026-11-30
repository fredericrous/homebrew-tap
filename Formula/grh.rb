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
  version "0.16.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.7/grh-0.16.7-aarch64-apple-darwin.tar.gz"
      sha256 "e651ff2a3c959f87a6b124442bc811c21f07a68afff8df36d7e8b0834130e9ba"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.7/grh-0.16.7-x86_64-apple-darwin.tar.gz"
      sha256 "5c3b8707e2d0f5872555e35ad73f054a1480b6b34621eb8057ee6491b16009c7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.7/grh-0.16.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "697f781e1bee3e3fddddb1748253c661c08fcc85c6bc142f841363546d3c6043"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.7/grh-0.16.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4a9e69f048b4d5adf9c74b7d75e06611ddaa57f2352c9d537cb6dd6c5868e560"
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
