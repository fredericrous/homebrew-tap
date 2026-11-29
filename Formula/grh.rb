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
  version "0.16.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.6/grh-0.16.6-aarch64-apple-darwin.tar.gz"
      sha256 "8d9fc5efe87a3f2196783e494bc0243fdde01816a443974cfb4d7a2da01bca52"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.6/grh-0.16.6-x86_64-apple-darwin.tar.gz"
      sha256 "348fb275f1920432de11aee575792ca534f9b5249a72bbdc5a3b5c9b4ad719ca"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.6/grh-0.16.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "62bec80cdf431865a1769c150af3bd4a9a504811eaec879193874f78851e0cbe"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.6/grh-0.16.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fa90949d84db7722f00042fa0d2a9355c1748212b70a29421077491bf365588c"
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
