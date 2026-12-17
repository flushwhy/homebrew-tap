class FeAT09 < Formula
  desc "CLI tool for managing and releasing projects (0.9 maintenance line)"
  homepage "https://github.com/flushwhy/fe"
  version "0.9.1"

  keg_only :versioned_formula
  url "https://github.com/flushwhy/fe/releases/download/v0.9.1/fe-macos-amd64"
  sha256 "20f459fd1d5f03147aecc641c5471b6b16acb1b37717b514ebeb6f47ef571201"

  on_arm do
    url "https://github.com/flushwhy/fe/releases/download/v0.9.1/fe-macos-arm64"
    sha256 "77d214be274d4c21f4e9feba21edc8d667a23fff49c87cbb2e269f1f476034f7"
  end

  def install
    bin.install Dir["fe-macos-*"].first => "fe"
  end

  test do
    assert_match "fe", shell_output("#{bin}/fe --help")
  end
end
