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
  version "6.28.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.28.0/greenbelay-6.28.0-aarch64-apple-darwin.tar.gz"
      sha256 "6596b93d25b999ab5fff591e9b59ae4429578cf4b3e7ed159e7f8612729da38f"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.28.0/greenbelay-6.28.0-x86_64-apple-darwin.tar.gz"
      sha256 "8a337e6d2fdd9b2c7c231ae03de6d0209324d889ffa8b7a08780542046d20ccf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.28.0/greenbelay-6.28.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "88cae857e27857d2d3e6dce4e442b4be9dd9513b37d5308c20e1d7134d9027ec"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.28.0/greenbelay-6.28.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0c31955267a22bd438257b87485f064ba3147c15e81654bcde2b4f303ae6208f"
    end
  end

  def install
    bin.install "greenbelay"
  end

  def refusing_by_default
    %w[ask-unopened-page block-reinstate bot-token-reach pipe-to-tail pkill-option-after-pattern plan-phases-open plan-review-panel suppressions-override survey-trimmed workspace-root-write]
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
