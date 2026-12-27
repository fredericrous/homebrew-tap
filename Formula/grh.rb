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
  version "0.16.22"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.22/grh-0.16.22-aarch64-apple-darwin.tar.gz"
      sha256 "db86a0a1fceaecf4ff1409918491cb879191f4bb0273fa80ccec6eafde1b3756"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.22/grh-0.16.22-x86_64-apple-darwin.tar.gz"
      sha256 "328439a38992b8fa8de02ae8aedb9fe6a6f224c9a9a1a6da07ab901d5f19d8cc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.22/grh-0.16.22-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "043926f773841c3075467b34ed073501d605a94fed2e69417a86068268e94600"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.22/grh-0.16.22-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "127b0fc2ce1e229e272a9788a63dd4fe7ae6d470df238fe03f8d4dfad2e0193f"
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
