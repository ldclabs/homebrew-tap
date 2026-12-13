class Dmsg < Formula
  desc "CLI and daemon for the private dMsg workspace and its agents"
  homepage "https://dmsg.net/"
  url "https://github.com/ldclabs/ic-panda/releases/download/2.2.2/dmsg-macos-arm64", using: :nounzip
  sha256 "e651b1833ada3fe763c307b6baa4c586b9906e26e62498cf85b7bbf8b32df82f"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/ldclabs/ic-panda/releases/download/2.2.2/dmsg-linux-arm64", using: :nounzip
      sha256 "18aceb0275d3092d1c3e2a47d21dea0f6e2e7aad69563fd46ab1d11bca2dabc9"
    end
    on_intel do
      url "https://github.com/ldclabs/ic-panda/releases/download/2.2.2/dmsg-linux-x86_64", using: :nounzip
      sha256 "0cb4da37c48b5c80aa4c908cd17e15bdea52fef0eaf5ab99555df35b9179f67b"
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
