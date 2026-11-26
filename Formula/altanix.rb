# typed: false
# frozen_string_literal: true

class Altanix < Formula
  desc "Altanix Verified Changes Engine - Architectural Code Review, MCP Server & SARIF 2.1.0 CLI"
  homepage "https://altanix.dev"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://altanix.dev/releases/altanix-darwin-arm64.tar.gz"
      sha256 "c6612e172c6f967abb158613610c8339eaf336443ae5ee8285c5688bb5385ab5"
    else
      url "https://altanix.dev/releases/altanix-darwin-amd64.tar.gz"
      sha256 "c6612e172c6f967abb158613610c8339eaf336443ae5ee8285c5688bb5385ab5"
    end
  end

  on_linux do
    url "https://altanix.dev/releases/altanix-linux-amd64.tar.gz"
    sha256 "0df8e64eccb256e63d9b43f494fb766730fbaf49f1487af911c4aacdf3edfeaa"
  end

  def install
    bin.install "altanix"
  end

  test do
    assert_match "altanix", shell_output("#{bin}/altanix --help")
  end
end
