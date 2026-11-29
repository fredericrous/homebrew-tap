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
  version "0.16.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.5/grh-0.16.5-aarch64-apple-darwin.tar.gz"
      sha256 "8e397c2c4717480c3e5d9526f70d634f1f495583173bf7b955ec17f65b8d1724"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.5/grh-0.16.5-x86_64-apple-darwin.tar.gz"
      sha256 "0a5525a8c0ff53015e6c8444f14540b926b82a8674bb34b232a5427b4cb050ec"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.5/grh-0.16.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "78b9675c8d63237e1c306f1da5889ea8a105e09cf29d83b5127878dfd057807a"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.5/grh-0.16.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2ce2b3ad2e402cb7262b39468314391634b1d6e24b7dc22ffdc9bc5148ecd22e"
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
