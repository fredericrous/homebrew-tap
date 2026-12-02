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
  version "6.22.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.22.0/greenbelay-6.22.0-aarch64-apple-darwin.tar.gz"
      sha256 "d72da91571060d1669e3cdd759b4b700a5a09e362b69dfb55e3c62c559c01c3c"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.22.0/greenbelay-6.22.0-x86_64-apple-darwin.tar.gz"
      sha256 "5e0470f35118ed0d66fd0b1dc69d762b00319e443b4db8f9dd2419241ea36c98"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.22.0/greenbelay-6.22.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "464ac7df91a5225d324181dcb75374c1e3b01894a29ed8ca6ec6246f020ab83f"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.22.0/greenbelay-6.22.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b2eaa7ae72f2dac726b34ffb731addc767df29c705689cff193dd7aabcdf5ca2"
    end
  end

  def install
    bin.install "greenbelay"
  end

  def refusing_by_default
    %w[ask-unopened-page block-reinstate pipe-to-tail pkill-option-after-pattern plan-phases-open plan-review-panel suppressions-override survey-trimmed workspace-root-write]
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
