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
  version "0.16.20"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.20/grh-0.16.20-aarch64-apple-darwin.tar.gz"
      sha256 "fa133658609631b6f45054dfc3b4f7f3f64e8bfb988c106d3546b026d68c2486"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.20/grh-0.16.20-x86_64-apple-darwin.tar.gz"
      sha256 "e5d97044340ad5a30991a475a6cd31bc602c94072825cd16a9d342b3f00a4c47"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/grh/releases/download/v0.16.20/grh-0.16.20-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9f59803ffc1c35ce2996b346c4ef704f388dc4431b351ea3357ed8c65dbfc02f"
    else
      url "https://github.com/greenharness/grh/releases/download/v0.16.20/grh-0.16.20-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b8179f6657b7cf766630023a6fd49affe330f21a70ddd78b4e98ba5105a96d09"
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
