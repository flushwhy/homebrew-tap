class FeAT010 < Formula
  desc "CLI tool for managing and releasing projects (0.10 maintenance line)"
  homepage "https://github.com/flushwhy/fe"
  version "0.10.0"

  keg_only :versioned_formula
  url "https://github.com/flushwhy/fe/releases/download/v0.10.0/fe-macos-amd64"
  sha256 "26fb0669d84002c8b6857c57265e7260dd2b3796b2f5bc75f16b6e6ff9bc20d3"

  on_arm do
    url "https://github.com/flushwhy/fe/releases/download/v0.10.0/fe-macos-arm64"
    sha256 "14612265ef7a7202f398ff225e073bb2795489fb3224f83420b6f3a03f41b5b3"
  end

  def install
    bin.install Dir["fe-macos-*"].first => "fe"
  end

  test do
    assert_match "fe", shell_output("#{bin}/fe --help")
  end
end
