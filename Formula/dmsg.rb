class Dmsg < Formula
  desc "CLI and daemon for the private dMsg workspace and its agents"
  homepage "https://dmsg.net/"
  url "https://github.com/ldclabs/ic-panda/releases/download/2.2.1/dmsg-macos-arm64", using: :nounzip
  sha256 "9fd870564b39f7567d8fb6da5971810e36811a49d04a7cd94d60357e460536c8"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/ldclabs/ic-panda/releases/download/2.2.1/dmsg-linux-arm64", using: :nounzip
      sha256 "36f015e4e62cc067152858aaa0779fbdb4f6afacbd66a3239adaa469085d39e1"
    end
    on_intel do
      url "https://github.com/ldclabs/ic-panda/releases/download/2.2.1/dmsg-linux-x86_64", using: :nounzip
      sha256 "d73d03870a1ce6b25fdd96ab6783811167f62fc1c959484b47add5624e2e19cd"
    end
  end

  def install
    binary = Dir["dmsg-*"].first
    chmod 0755, binary
    bin.install binary => "dmsg"
  end

  def caveats
    <<~TEXT
      Start the daemon and log in (production; ~/.dmsg/config.toml picks
      another deployment):
        dmsg start && dmsg login
      After an upgrade, restart a running daemon to use the new binary:
        dmsg restart
    TEXT
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dmsg --version")
  end
end
