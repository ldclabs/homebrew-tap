class Dmsg < Formula
  desc "CLI and daemon for the private dMsg workspace and its agents"
  homepage "https://dmsg.net/"
  url "https://github.com/ldclabs/ic-panda/releases/download/2.2.4/dmsg-macos-arm64", using: :nounzip
  sha256 "e52bb1165657797aa4b9f67d4c879a487e40e38481399eb7ce61e63547813e5c"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/ldclabs/ic-panda/releases/download/2.2.4/dmsg-linux-arm64", using: :nounzip
      sha256 "b6dfd8732bd46300cc8f59236f6b920ebdb241050138a4e6c3a41659aafa29e9"
    end
    on_intel do
      url "https://github.com/ldclabs/ic-panda/releases/download/2.2.4/dmsg-linux-x86_64", using: :nounzip
      sha256 "1693c5237e2ce0aed165af6f3235d8c1b139789654988efc192b6194f8adff99"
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
