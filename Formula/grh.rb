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
  version "0.16.17"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.17/grh-0.16.17-aarch64-apple-darwin.tar.gz"
      sha256 "d597eeba295353199608c6754d32b0892940654f0b96e6f2969dc0c56d0e1c43"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.17/grh-0.16.17-x86_64-apple-darwin.tar.gz"
      sha256 "88740288c6d7a6c13f50608fe1535efdbb9958563ce8a1d93dc8f754e2c57410"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.17/grh-0.16.17-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b2f386df195cef377af2f763fd0ef9157cdaded7cccd1efa161ba388f12e52ee"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.17/grh-0.16.17-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "631b879d7fdf81bb460859b5ccc530d9912b52375e697662de07a25834eafca1"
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
