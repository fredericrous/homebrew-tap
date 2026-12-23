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
  version "0.16.19"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.19/grh-0.16.19-aarch64-apple-darwin.tar.gz"
      sha256 "29538f62e06a7befaf71ac7cc33879716d7799078086ae132897bc633cedb338"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.19/grh-0.16.19-x86_64-apple-darwin.tar.gz"
      sha256 "a43a0228f69f77caac456765a73bf2d7f9188b9ebbb19a40ab0c7140b3972e16"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.19/grh-0.16.19-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9a6e040194bfbf0852e81f8207aa7276fd4ccc62b897152072c006ac11fe68ad"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.19/grh-0.16.19-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "65be8521ad6e41896c5a78b4d0c9fae3ab9eb4433a495f82c065a339759d86b2"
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
