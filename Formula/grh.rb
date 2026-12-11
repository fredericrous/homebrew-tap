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
  version "0.16.13"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.13/grh-0.16.13-aarch64-apple-darwin.tar.gz"
      sha256 "e131fa19e42a1c77908042fde4beee5adc6d58a6e11e54ee0a918f4a120c99f0"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.13/grh-0.16.13-x86_64-apple-darwin.tar.gz"
      sha256 "30cf6a128022520ed897401468c55b37400362d21c6fbec99af0abfdce1832ed"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.13/grh-0.16.13-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ec822a2cbd2e829d9807d1b5bfdc9d542682d71000f0cd5112cd7da2b25a4810"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.13/grh-0.16.13-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "96cc32cba87ef59675a19cf3be2da8a7d0e0dedd69deefaaac58b88b9ca79ee4"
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
