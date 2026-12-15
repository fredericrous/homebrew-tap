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
  version "0.16.15"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.15/grh-0.16.15-aarch64-apple-darwin.tar.gz"
      sha256 "dd1c02b84d3f40404e5c7627d494861594afe8da55f82cf93f5fb654e2d94e74"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.15/grh-0.16.15-x86_64-apple-darwin.tar.gz"
      sha256 "8a12a28407e21f85103cd4be23e8e5b8a230295764f06f9964c104d374963a87"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.15/grh-0.16.15-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "87222c53cc37455d71c19f1a1cd443efbdc74cb7702480e98d160b95d9268ed7"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.15/grh-0.16.15-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "53e1fe1615a889a1252ce490e3dd96f34b3ef3e6a59596c1dfe203ee31533f41"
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
