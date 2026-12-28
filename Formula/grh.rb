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
  version "0.16.23"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.23/grh-0.16.23-aarch64-apple-darwin.tar.gz"
      sha256 "1c7d348a26446458e6554ab53faa46e9fb732a010fc412f518b047efb9c9553f"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.23/grh-0.16.23-x86_64-apple-darwin.tar.gz"
      sha256 "7f1f2c4c31e4c0ccae99d27ea571d888b32ecb7d276cfd90ae952da4be9e9a7f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.23/grh-0.16.23-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "abb058d8919a85fefe171d64a82e5305cabfaaf86f47fce055fb77e442fd3bfa"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.23/grh-0.16.23-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2f84c314a82759e61c4f71ec7a716b0b871988df21a5a01491bf869b717c7f9e"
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
