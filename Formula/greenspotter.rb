class Greenspotter < Formula
  desc "Checks a tree against the decided code rules a linter matches exactly, and marks candidate lines for reviewers (ADR-0044)"
  homepage "https://github.com/greenharness/greenspotter"
  version "0.24.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/greenharness/greenspotter/releases/download/v0.24.0/greenspotter-0.24.0-aarch64-apple-darwin.tar.gz"
      sha256 "3fd77e544c36830e2c86f7042f73603c24513ae7817e6035bfceafcdbe4b7bbe"
    end
    on_intel do
      url "https://github.com/greenharness/greenspotter/releases/download/v0.24.0/greenspotter-0.24.0-x86_64-apple-darwin.tar.gz"
      sha256 "5f7293cc4a275cbd28623c747bd8a61d6e9a460621eca414a7da8bd3ec033507"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/greenharness/greenspotter/releases/download/v0.24.0/greenspotter-0.24.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f24bebdcfa6bf844f523aa1841ded8964618c89f0381f7daa1dbe2b711bb6365"
    end
    on_intel do
      url "https://github.com/greenharness/greenspotter/releases/download/v0.24.0/greenspotter-0.24.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6f1d61ae09d1bdcefdcb7ef405c3c07c13dff481f40c662dc331dce8bee57f8a"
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
