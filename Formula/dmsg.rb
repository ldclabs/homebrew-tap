class Dmsg < Formula
  desc "CLI and daemon for the private dMsg workspace and its agents"
  homepage "https://dmsg.net/"
  url "https://github.com/ldclabs/ic-panda/releases/download/1.6.3/dmsg-macos-arm64", using: :nounzip
  sha256 "bd5da0d9de44eb2d36b6b345f8b37ab4a3238b301ffbce2e4ef2f3281ecd4ee1"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/ldclabs/ic-panda/releases/download/1.6.3/dmsg-linux-arm64", using: :nounzip
      sha256 "cd1fbd6a586e0321f26fd8ec510276ffaa6b0bc6af3babdf2af064690fe97f84"
    end
    on_intel do
      url "https://github.com/ldclabs/ic-panda/releases/download/1.6.3/dmsg-linux-x86_64", using: :nounzip
      sha256 "4133d2fcdc898bfe8677d7b9cb2cea48d0e5d0a533ae4466eef4a3901f3f525d"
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
