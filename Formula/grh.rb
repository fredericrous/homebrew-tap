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
  version "0.16.12"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.12/grh-0.16.12-aarch64-apple-darwin.tar.gz"
      sha256 "f1c6d8cb16f26765d6e8219ab762d33970c63bf984d1d0a79338a9ea64c25bbb"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.12/grh-0.16.12-x86_64-apple-darwin.tar.gz"
      sha256 "1fdd87591f9ac800f668589e11648e1d142fb92908c7d56afcec2bfd849b7397"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.12/grh-0.16.12-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bd3f914ab3877e396269db89acd5448d520e912dc492975fd6fde3779952d2d3"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.12/grh-0.16.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "093e4694f167f694f3e9191bfff481379fff377e57e39cef78a3c92da5452b6f"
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
