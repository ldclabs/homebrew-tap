class Dmsg < Formula
  desc "CLI and daemon for the private dMsg workspace and its agents"
  homepage "https://dmsg.net/"
  url "https://github.com/ldclabs/ic-panda/releases/download/2.2.6/dmsg-macos-arm64", using: :nounzip
  sha256 "b1455745f211992e27244190ebf1eb937827cc4e1becbb227990fa7ce2a08fd4"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/ldclabs/ic-panda/releases/download/2.2.6/dmsg-linux-arm64", using: :nounzip
      sha256 "99df801a1eea99286dd091aa05fa4b5b2c61780d4ea1942beb19a2c2a6312a57"
    end
    on_intel do
      url "https://github.com/ldclabs/ic-panda/releases/download/2.2.6/dmsg-linux-x86_64", using: :nounzip
      sha256 "3672ab9f3b4f7db66e00e4837b5da8a6d0af216fda74731989a8edd051719087"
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
