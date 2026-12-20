class Luacomp < Formula
  desc "Native Lua research compiler"
  homepage "https://github.com/flushwhy/luacomp"
  url "https://github.com/flushwhy/luacomp/releases/download/v0.2.2/luacomp-linux.zip"
  version "0.2.2"
  sha256 "284e6ee6f44bf7d1a53fb8160e39e3c41a573bbd0e0b426ca084f6cdb06eec04"
  license "BSD-3-Clause"

  depends_on "llvm"

  on_macos do
    on_arm do
      url "https://github.com/flushwhy/luacomp/releases/download/v0.2.2/luacomp-macos-arm64.zip"
      sha256 "4e2a13a665941ca19aa1234262460e0c17e20297a6022372393d93ea9f0a23bd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flushwhy/luacomp/releases/download/v0.2.2/luacomp-linux-arm64.zip"
      sha256 "fa1af4c9cc2aebd99586248a671913aa605fcb2b97815d55481073461737b759"
    end
  end

  def install
    bin.install "luacomp"
  end

  test do
    assert_match "luacomp", shell_output("#{bin}/luacomp --help")
  end
end
