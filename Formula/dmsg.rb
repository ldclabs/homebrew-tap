class Dmsg < Formula
  desc "CLI and daemon for the private dMsg workspace and its agents"
  homepage "https://dmsg.net/"
  url "https://github.com/ldclabs/ic-panda/releases/download/2.2.0/dmsg-macos-arm64", using: :nounzip
  sha256 "37e0082287d56da0702a2c5b3cd90479210e21e292fc3ecefa2e1456d7da08fc"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/ldclabs/ic-panda/releases/download/2.2.0/dmsg-linux-arm64", using: :nounzip
      sha256 "1bfb2da4c14d19e8f390ab7e5ad9aa17685aa246dc18aad2fd49ac84dad6cada"
    end
    on_intel do
      url "https://github.com/ldclabs/ic-panda/releases/download/2.2.0/dmsg-linux-x86_64", using: :nounzip
      sha256 "b7839ce3fc3bb2906f8f4a57320c0931fa7c2ef3bf8ebf2503fc1b3cb7d4f631"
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
