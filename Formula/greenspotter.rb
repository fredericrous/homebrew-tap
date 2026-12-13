class Greenspotter < Formula
  desc "Checks a tree against the decided code rules a linter matches exactly, and marks candidate lines for reviewers (ADR-0044)"
  homepage "https://github.com/greenharness/greenspotter"
  version "0.23.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/greenharness/greenspotter/releases/download/v0.23.1/greenspotter-0.23.1-aarch64-apple-darwin.tar.gz"
      sha256 "981bca0f84be46c7f21511f7075e90adf0c621d3bb92ff1aa47cd94086a642f5"
    end
    on_intel do
      url "https://github.com/greenharness/greenspotter/releases/download/v0.23.1/greenspotter-0.23.1-x86_64-apple-darwin.tar.gz"
      sha256 "cfbdaf047f920c08d841e40654f0d9324f798ee00ec89b26a818ee41fb2b689e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/greenharness/greenspotter/releases/download/v0.23.1/greenspotter-0.23.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "673abb5b973c96757f5e35ac0c1f1a59a6cea1a1f7de1dcf93066733ba31ad5d"
    end
    on_intel do
      url "https://github.com/greenharness/greenspotter/releases/download/v0.23.1/greenspotter-0.23.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f40552d868d6f202850672e7dfa9e0863206e072b503087e779115449d536654"
    end
  end

  def install
    bin.install "greenspotter"
  end

  def caveats
    <<~EOS
      `greenspotter check` and `greenspotter candidates` need ast-grep at the version
      named in AST_GREP_VERSION (0.51.0 at this release). Install it with
      `brew install ast-grep` or from https://github.com/ast-grep/ast-grep/releases.
      This formula does not depend on ast-grep: that dependency can pull in a
      source build of Python.
    EOS
  end

  test do
    assert_match "greenspotter #{version}", shell_output("#{bin}/greenspotter --version")
  end
end
