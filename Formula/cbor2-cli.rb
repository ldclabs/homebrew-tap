class Cbor2Cli < Formula
  desc "CBOR command-line converter and diagnostic notation inspector"
  homepage "https://github.com/ldclabs/cbor2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ldclabs/cbor2/releases/download/v1.2.1/cbor-macos-arm64", using: :nounzip
      sha256 "78c46b8819a75c5fef9d630d502657bf3d070d68c94a0061fc6c43e1ca840496"
    else
      url "https://github.com/ldclabs/cbor2/releases/download/v1.2.1/cbor-macos-x86_64", using: :nounzip
      sha256 "c55d21a501146d34cb83841696fc4333d8777891ca65a4a28893f0600b481aca"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ldclabs/cbor2/releases/download/v1.2.1/cbor-linux-arm64", using: :nounzip
      sha256 "2f9db0256ebccdaa7c59ca8a8c4fa21fe45b1925a66e92a2246acca160a2f096"
    else
      url "https://github.com/ldclabs/cbor2/releases/download/v1.2.1/cbor-linux-x86_64", using: :nounzip
      sha256 "5ed62b0f4b1b6b3c28b6fdaec5fe1d3e90d94ecd21fabe513d39a2faecb86c30"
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
