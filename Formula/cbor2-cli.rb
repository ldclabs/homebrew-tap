class Cbor2Cli < Formula
  desc "CBOR command-line converter and diagnostic notation inspector"
  homepage "https://github.com/ldclabs/cbor2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ldclabs/cbor2/releases/download/v1.3.0/cbor-macos-arm64", using: :nounzip
      sha256 "58c3dcd6e681525278a474b26b1f57761ade6715099eb6a169049fdcd57cd842"
    else
      url "https://github.com/ldclabs/cbor2/releases/download/v1.3.0/cbor-macos-x86_64", using: :nounzip
      sha256 "c5a31e9987886988f425de605d8f6824267c1460d359ab51edc83d2740d4a08d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ldclabs/cbor2/releases/download/v1.3.0/cbor-linux-arm64", using: :nounzip
      sha256 "57b32ef8e49f608702a002b6fb69d9446b2b3038242eae02438576e88bb0e5ab"
    else
      url "https://github.com/ldclabs/cbor2/releases/download/v1.3.0/cbor-linux-x86_64", using: :nounzip
      sha256 "7e04893ceeb73f66846cea2e3ae16b770a6494c622671b8292a9b8b5f8c71b32"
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
