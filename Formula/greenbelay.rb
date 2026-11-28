# Homebrew formula for greenbelay, formerly greenpiste (and amont-agent).
#
# The source of truth for Formula/greenbelay.rb in fredericrous/homebrew-tap:
# the release's `publish-tap` job copies this file there, rewrites its
# version, its four url/sha pairs and its list of rules that refuse by
# default from the release's own SHA256SUMS and binary
# (scripts/bump-tap.py), records the rename greenpiste -> greenbelay in the
# tap's formula_renames.json and removes Formula/greenpiste.rb, all in one
# tap commit made after the release assets exist. No old-name binary is
# installed (ADR-0071).
class Greenbelay < Formula
  desc "A guard for Claude Code's tool calls"
  homepage "https://github.com/greenharness/greenbelay"
  version "6.18.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.18.4/greenbelay-6.18.4-aarch64-apple-darwin.tar.gz"
      sha256 "84fd0bc7b58d0048d46117c225ddd82ccbe3727e311374352dc0997cd2529568"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.18.4/greenbelay-6.18.4-x86_64-apple-darwin.tar.gz"
      sha256 "c1886328e2087daaea21292f5873087a5b60f0ed3157ee6d911beae8c7cc18df"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.18.4/greenbelay-6.18.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aae33012381fc12fcd5a7accc0c5a0e4725aef00e4d1389251ca6a2f5eee8d98"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.18.4/greenbelay-6.18.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fe93031317af3a305a5b44ca4f07f69aa32829bf2861df8afae626d889508567"
    end
  end

  def install
    bin.install "greenbelay"
  end

  def refusing_by_default
    %w[ask-unopened-page block-reinstate pipe-to-tail pkill-option-after-pattern plan-phases-open plan-review-panel suppressions-override workspace-root-write]
  end

  def caveats
    <<~EOS
      greenpiste is now greenbelay, and no greenpiste or amont-agent binary
      is installed. Hook entries in ~/.claude/settings.json that call
      greenpiste fail until their command is renamed: replace the greenpiste
      path in each command with the greenbelay one (greenbelay install does not
      recognise greenpiste entries as its own, and would add a second handler
      beside each). When none is left, this prints nothing:

        grep -n greenpiste ~/.claude/settings.json

      Rules that refuse by default: #{refusing_by_default.join(", ")}
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/greenbelay --version")
    rules = shell_output("#{bin}/greenbelay rules --json")
    refusing_by_default.each { |id| assert_match id, rules }
  end
end
