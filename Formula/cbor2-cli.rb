class Cbor2Cli < Formula
  desc "CBOR command-line converter and diagnostic notation inspector"
  homepage "https://github.com/ldclabs/cbor2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ldclabs/cbor2/releases/download/v1.3.1/cbor-macos-arm64", using: :nounzip
      sha256 "a7f588578d34b27df5029792a5a0aa655ec981d1dc4c5352731ac884d5cf7c08"
    else
      url "https://github.com/ldclabs/cbor2/releases/download/v1.3.1/cbor-macos-x86_64", using: :nounzip
      sha256 "578e761a015572c7f66b50a95c0ed3fa333f16fe83bdb10e1c696c3be6ef0981"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ldclabs/cbor2/releases/download/v1.3.1/cbor-linux-arm64", using: :nounzip
      sha256 "4fa869965ebcf1b982ef0b746635cf34bc786c1ecfe6ed6c1dafe93f7601f22e"
    else
      url "https://github.com/ldclabs/cbor2/releases/download/v1.3.1/cbor-linux-x86_64", using: :nounzip
      sha256 "2764fcc11baf3595b11da0bb1c27992e6d6cfc0f145694344016cc4a7663856f"
    end
  end

  def install
    binary = Dir["cbor-*"].first
    chmod 0755, binary
    bin.install binary => "cbor"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cbor --version")
    assert_match(/\{\s+1: 2\s+\}/, shell_output("#{bin}/cbor a10102"))
  end
end
