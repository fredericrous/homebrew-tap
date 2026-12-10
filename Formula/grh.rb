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
  version "0.16.11"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.11/grh-0.16.11-aarch64-apple-darwin.tar.gz"
      sha256 "09af68feabd76b0840ef5227f7e273780fc2d7d5bde2b848ba71c68c45171d59"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.11/grh-0.16.11-x86_64-apple-darwin.tar.gz"
      sha256 "7e9b0d864a4e596d2b892a56e2cf1a27d4637359a9ba6340f37223c7d721c5d2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.11/grh-0.16.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c8a783a7f9a34a7a85823970a0b9612bbd9705988f516ae6855f9471f14f2e13"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.11/grh-0.16.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ddb0a7b3f8e3578a2754a801d43e86f36709cbc271008089c3d600349d8d37bc"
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
