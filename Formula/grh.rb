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
  version "0.16.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.10/grh-0.16.10-aarch64-apple-darwin.tar.gz"
      sha256 "750ead09e62ada99c4c14f774497e233bfc3c120d79d67fcd446d43232bb9dbb"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.10/grh-0.16.10-x86_64-apple-darwin.tar.gz"
      sha256 "9ca69980f04fee785b70b7393b4bbee401b9822f4fdada4112ad8805164b716d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.10/grh-0.16.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "73232b8579aabb35c3f72591d228dc42058ae1e9cb529205ba82b096713532e6"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.10/grh-0.16.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4800a2edb211d1eb1e50ec9028a3a9eeb95fb3ddcacfa64581451410fa3b3679"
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
