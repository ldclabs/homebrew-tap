class Cbor2Cli < Formula
  desc "CBOR command-line converter and diagnostic notation inspector"
  homepage "https://github.com/ldclabs/cbor2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ldclabs/cbor2/releases/download/v1.3.2/cbor-macos-arm64", using: :nounzip
      sha256 "09dd6bda529f971917343c270b502fd53abed0c447b7ad632468861f48cc05bf"
    else
      url "https://github.com/ldclabs/cbor2/releases/download/v1.3.2/cbor-macos-x86_64", using: :nounzip
      sha256 "50b4daa132ec200b9a2d8cb9a4ffbc427110cba8f5106297794e1a2c9f2d9749"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ldclabs/cbor2/releases/download/v1.3.2/cbor-linux-arm64", using: :nounzip
      sha256 "01cf8ad1ba93c847630bdb45b61dcbb61d2aa3b8f4e83feb876b8f9dc0085138"
    else
      url "https://github.com/ldclabs/cbor2/releases/download/v1.3.2/cbor-linux-x86_64", using: :nounzip
      sha256 "bfecd16c3b5c771b09af1d33965e2f4e651b38d124bbcb4d3e9475264899b416"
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
