class Greenspotter < Formula
  desc "Checks a tree against the decided code rules a linter matches exactly, and marks candidate lines for reviewers (ADR-0044)"
  homepage "https://github.com/greenharness/greenspotter"
  version "0.25.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/greenharness/greenspotter/releases/download/v0.25.0/greenspotter-0.25.0-aarch64-apple-darwin.tar.gz"
      sha256 "5c0f58a53c70c25a37e02273efd912699049ad7eafb297461e34ab677bb94581"
    end
    on_intel do
      url "https://github.com/greenharness/greenspotter/releases/download/v0.25.0/greenspotter-0.25.0-x86_64-apple-darwin.tar.gz"
      sha256 "05e8e2ac83ed97a9a4114d0c2c7fb79710f11d62a3ef65c08099a742f0e18c41"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/greenharness/greenspotter/releases/download/v0.25.0/greenspotter-0.25.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e6cd4a158ca6d86284a0df5cc0115a3032f0373729f7da75d2538c917d5642b7"
    end
    on_intel do
      url "https://github.com/greenharness/greenspotter/releases/download/v0.25.0/greenspotter-0.25.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a85d1be41d091a48572c4052bc45eec82c2bb0a2316c2005ce953b4e359c4fb5"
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
