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
  version "0.16.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.4/grh-0.16.4-aarch64-apple-darwin.tar.gz"
      sha256 "47331b2fce94cb432e4767e8cfb61334dab5e1e5a11dd61890dc550ae0bb5968"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.4/grh-0.16.4-x86_64-apple-darwin.tar.gz"
      sha256 "b2a21d8a78c8db0c250def19851833e51e789e8b8841b7edbcc3e95fb737eae7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.4/grh-0.16.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a09695c36dcfaecd224112d19b59facd499f96b4bee24e287310371344b01613"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.4/grh-0.16.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5c88a04dcf38a3b68ff79b906cf3bc03a548341a9296c1e7406820818ab523d0"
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
