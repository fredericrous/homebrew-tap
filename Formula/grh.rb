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
  version "0.16.14"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.14/grh-0.16.14-aarch64-apple-darwin.tar.gz"
      sha256 "cc003882eb4ab04721681f96eb9a783238b7c2bf6d3739fe2eeec317fa1b99ee"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.14/grh-0.16.14-x86_64-apple-darwin.tar.gz"
      sha256 "ac7c5ab11bb4d87c844c574083af3034eb2e6f310166d454d2bd19a3f3b02282"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.14/grh-0.16.14-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2c793ec3cd5dad8987c4fff9fcacb40183a941d50752b44b4d7ed4e82108ee85"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.14/grh-0.16.14-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7de4f37a55c27504f97d1780a88bd7fa5e774bfd33a050fec9e78c478b61cb1d"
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
