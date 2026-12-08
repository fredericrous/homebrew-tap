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
  version "6.26.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.26.2/greenbelay-6.26.2-aarch64-apple-darwin.tar.gz"
      sha256 "2e50ee1ba86fbd074568a7dfa91df61129e0d4a81df626e54bc1f2012249f92f"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.26.2/greenbelay-6.26.2-x86_64-apple-darwin.tar.gz"
      sha256 "f98a93ca21adb74bab8501bfb26f4a3d7af8e9b4d5b2ec65c870894dec2178f1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.26.2/greenbelay-6.26.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fe74103bc2cb3342d4f092e7431223851c3cbf8fd560db25ad8b4846d4153404"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.26.2/greenbelay-6.26.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a39af34a2a5bcc37579297b3041fa6c39d0b7a4e5b864ad1c38b028076bcff67"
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
