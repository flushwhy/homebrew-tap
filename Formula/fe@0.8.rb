class FeAT08 < Formula
  desc "CLI tool for managing and releasing projects (0.8 maintenance line)"
  homepage "https://github.com/flushwhy/fe"
  version "0.8.9"

  keg_only :versioned_formula
  url "https://github.com/flushwhy/fe/releases/download/v0.8.9/fe-macos-amd64"
  sha256 "7b85d69aa21c76c6cebc4c6b7632e835f2693f9c5750cb9a1f4ef15dd130719d"

  on_arm do
    url "https://github.com/flushwhy/fe/releases/download/v0.8.9/fe-macos-arm64"
    sha256 "274dc65b3eb76ac2ed1b3e4c33bbabceab78897ff8bcac8fd18f420abc2f02de"
  end

  def install
    bin.install Dir["fe-macos-*"].first => "fe"
  end

  test do
    assert_match "fe", shell_output("#{bin}/fe --help")
  end
end
