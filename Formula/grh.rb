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
  version "0.16.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.9/grh-0.16.9-aarch64-apple-darwin.tar.gz"
      sha256 "604a8e09910265322300b28193524ef27965b50b7f65deba38e6f26c4bc090c3"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.9/grh-0.16.9-x86_64-apple-darwin.tar.gz"
      sha256 "90fb89dc0428126edc37675016d8eb2ad3a0c1b4f2c6e60dd7d408c2b6b22ca7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.9/grh-0.16.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d4bec98d7e1f2a3814e685fdc47077c58508449b166bb3db1184ab4f1cfa46ca"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.9/grh-0.16.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8ab83836a5303054963b1f8b4b7b930ceec99c58f7c035b77741c996bcf08795"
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
