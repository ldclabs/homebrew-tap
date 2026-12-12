class Cbor2Cli < Formula
  desc "CBOR command-line converter and diagnostic notation inspector"
  homepage "https://github.com/ldclabs/cbor2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ldclabs/cbor2/releases/download/v1.2.2/cbor-macos-arm64", using: :nounzip
      sha256 "50832e6d0e105daadfabccab99f518dedb088fa85b20281ca06147a7e363ac2d"
    else
      url "https://github.com/ldclabs/cbor2/releases/download/v1.2.2/cbor-macos-x86_64", using: :nounzip
      sha256 "32e9961366a65d2b4fd6a81d288c2c70cf99f220cb3b8ea441e5d0264b0ddbd9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ldclabs/cbor2/releases/download/v1.2.2/cbor-linux-arm64", using: :nounzip
      sha256 "cead74500ed69904accd8fc2e5439804d89104931cc228acc0a2c43713a5b588"
    else
      url "https://github.com/ldclabs/cbor2/releases/download/v1.2.2/cbor-linux-x86_64", using: :nounzip
      sha256 "3440427f2f5fa30a12f8a7f737f43358d49dc804767e4b92e12929f70b2a9a74"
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
