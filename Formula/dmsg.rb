class Dmsg < Formula
  desc "CLI and daemon for the private dMsg workspace and its agents"
  homepage "https://dmsg.net/"
  url "https://github.com/ldclabs/ic-panda/releases/download/2.2.7/dmsg-macos-arm64", using: :nounzip
  sha256 "cce82920f4487eb6d07fe822884f4b3e7e4b57f8951a8b90ff08519afbdade2a"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/ldclabs/ic-panda/releases/download/2.2.7/dmsg-linux-arm64", using: :nounzip
      sha256 "750f12397f8f5176d76aa525d5bb96f49f1faa90f578e77edd71a6e111eeeef7"
    end
    on_intel do
      url "https://github.com/ldclabs/ic-panda/releases/download/2.2.7/dmsg-linux-x86_64", using: :nounzip
      sha256 "3e42c3c5df6fdff649479bcfa22475744affdb8698e5d30c3f81d95acff36f9a"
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
