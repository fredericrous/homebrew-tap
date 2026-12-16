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
  version "0.16.16"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.16/grh-0.16.16-aarch64-apple-darwin.tar.gz"
      sha256 "ae1862c15fbdae2717706719daf97e50842b34d81d366a1e7f2707b671edcfe4"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.16/grh-0.16.16-x86_64-apple-darwin.tar.gz"
      sha256 "05ff7a454c31970a40e2bc1d6d925845f951e7b6c84492ac700d8bd1087268ec"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.16/grh-0.16.16-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "748e709883b54dea2b98b09e7f4cf6dc4f938a593f191de8ff77048f8076ed6d"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.16/grh-0.16.16-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8f4c1397af6fc041eccbfc2ef355ad2cdada46aa2922f90b7f28eefcbb48cf56"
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
