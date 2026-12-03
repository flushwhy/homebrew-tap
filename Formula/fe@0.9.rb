class FeAT09 < Formula
  desc "CLI tool for managing and releasing projects (0.9 maintenance line)"
  homepage "https://github.com/flushwhy/fe"
  version "0.9.0"

  keg_only :versioned_formula
  url "https://github.com/flushwhy/fe/releases/download/v0.9.0/fe-macos-amd64"
  sha256 "71ad38077230ca01dee87c3852fb1c64d31d856fd1459edb49b03c50503c6389"

  on_arm do
    url "https://github.com/flushwhy/fe/releases/download/v0.9.0/fe-macos-arm64"
    sha256 "c17418d1cacfb4cbdc69bfdaf1e1a137384d2f14b012b648b38dd3da9fc48afe"
  end

  def install
    bin.install Dir["fe-macos-*"].first => "fe"
  end

  test do
    assert_match "fe", shell_output("#{bin}/fe --help")
  end
end
