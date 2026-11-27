# typed: false
# frozen_string_literal: true

class Altanix < Formula
  desc "Altanix Verified Changes Engine - Architectural Code Review, MCP Server & SARIF 2.1.0 CLI"
  homepage "https://altanix.dev"
  version "0.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://altanix.dev/releases/altanix-darwin-arm64.tar.gz"
      sha256 "36559d330dede0ff9f7cd4afe80f7e11c44f76cb2b66c673bddb78e74bb0e55c"
    else
      url "https://altanix.dev/releases/altanix-darwin-amd64.tar.gz"
      sha256 "36559d330dede0ff9f7cd4afe80f7e11c44f76cb2b66c673bddb78e74bb0e55c"
    end
  end

  on_linux do
    url "https://altanix.dev/releases/altanix-linux-amd64.tar.gz"
    sha256 "7b3e78d2d3a0f8e842be139f54ae49ee788dcd1af79c1255e5a952acc3254566"
  end

  def install
    bin.install "altanix"
  end

  test do
    assert_match "altanix", shell_output("#{bin}/altanix --help")
  end
end
