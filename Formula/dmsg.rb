class Dmsg < Formula
  desc "CLI and daemon for the private dMsg workspace and its agents"
  homepage "https://dmsg.net/"
  url "https://github.com/ldclabs/ic-panda/releases/download/2.4.1/dmsg-macos-arm64", using: :nounzip
  sha256 "5fbf19cea04709ba061f67296d4f15c44c54bc237f00ff6f73c5e0d64e25994b"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/ldclabs/ic-panda/releases/download/2.4.1/dmsg-linux-arm64", using: :nounzip
      sha256 "aeeb2b075f998cae928070301ec3427f2c49a5b6fed933736957ce58722cd5b3"
    end
    on_intel do
      url "https://github.com/ldclabs/ic-panda/releases/download/2.4.1/dmsg-linux-x86_64", using: :nounzip
      sha256 "8608d5d1c49e44e07e2a921da40eaea23ac735bb30c976bef9fe46207181293b"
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
