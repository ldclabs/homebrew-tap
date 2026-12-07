class Dmsg < Formula
  desc "CLI and daemon for the private dMsg workspace and its agents"
  homepage "https://dmsg.net/"
  url "https://github.com/ldclabs/ic-panda/releases/download/2.1.0/dmsg-macos-arm64", using: :nounzip
  sha256 "016684b0ec02dbf103c1062b98fb97f3c809bb099f55a7efb5cecb58f1661f1e"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/ldclabs/ic-panda/releases/download/2.1.0/dmsg-linux-arm64", using: :nounzip
      sha256 "7d03bfebfacc4419ef001934f755a6afa2993e82d02879e870729dd968b34709"
    end
    on_intel do
      url "https://github.com/ldclabs/ic-panda/releases/download/2.1.0/dmsg-linux-x86_64", using: :nounzip
      sha256 "a1f2f1c8ba6ecd737c8d2e9d28a1343cffff7bfd93e296f135187c2b06935844"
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
