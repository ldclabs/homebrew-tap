class Dmsg < Formula
  desc "CLI and daemon for the private dMsg workspace and its agents"
  homepage "https://dmsg.net/"
  url "https://github.com/ldclabs/ic-panda/releases/download/2.2.8/dmsg-macos-arm64", using: :nounzip
  sha256 "7bf43b3ad4d08192bc090d7086213a66bf31cf7abd6ab86aa42b44839b9cfad3"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/ldclabs/ic-panda/releases/download/2.2.8/dmsg-linux-arm64", using: :nounzip
      sha256 "808f3eb23fb1d87ed7f887c2e7e4754e1d89990ca4b3b7a16b9f2f0922ac9581"
    end
    on_intel do
      url "https://github.com/ldclabs/ic-panda/releases/download/2.2.8/dmsg-linux-x86_64", using: :nounzip
      sha256 "00e682706784071649069647bb6bca5a10a2f5ee796d58e71f52c748e139169f"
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
