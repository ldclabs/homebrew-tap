class Cbor2Cli < Formula
  desc "CBOR command-line converter and diagnostic notation inspector"
  homepage "https://github.com/ldclabs/cbor2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ldclabs/cbor2/releases/download/v1.2.3/cbor-macos-arm64", using: :nounzip
      sha256 "99d662050c71c53eaa60b956908128aa1ffcf229a073ed24990f9ffab19ca54f"
    else
      url "https://github.com/ldclabs/cbor2/releases/download/v1.2.3/cbor-macos-x86_64", using: :nounzip
      sha256 "84a19429bca98f53714583ddc764e5c56d2b81b94ae7dc70ff71cc7f2295fc77"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ldclabs/cbor2/releases/download/v1.2.3/cbor-linux-arm64", using: :nounzip
      sha256 "d5ac386c1e05e0ebcb666668f1700354149ac7a2fe3a9738db5317275ca15c0e"
    else
      url "https://github.com/ldclabs/cbor2/releases/download/v1.2.3/cbor-linux-x86_64", using: :nounzip
      sha256 "df4ad9d8fa5d368e0235adc4004e504abd83f76de5a38de91afaf86e3ed4cbd3"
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
