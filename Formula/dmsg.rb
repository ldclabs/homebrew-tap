class Dmsg < Formula
  desc "CLI and daemon for the private dMsg workspace and its agents"
  homepage "https://dmsg.net/"
  url "https://github.com/ldclabs/ic-panda/releases/download/1.6.4/dmsg-macos-arm64", using: :nounzip
  sha256 "0bd1aaaa6e6a8f9a74eec7629a15909375f1589837b155376cd60c94557c693b"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/ldclabs/ic-panda/releases/download/1.6.4/dmsg-linux-arm64", using: :nounzip
      sha256 "e7e68f746b09be7197e5b7f898d61538ec7c2c83886f1a9b80a596340372b5c2"
    end
    on_intel do
      url "https://github.com/ldclabs/ic-panda/releases/download/1.6.4/dmsg-linux-x86_64", using: :nounzip
      sha256 "1465c65719f6195c523a607c4f34f5ec335530305a5143a829701e724ee9e10d"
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
