class Dmsg < Formula
  desc "CLI and daemon for the private dMsg workspace and its agents"
  homepage "https://dmsg.net/"
  url "https://github.com/ldclabs/ic-panda/releases/download/2.2.3/dmsg-macos-arm64", using: :nounzip
  sha256 "989b8a4ab7f9699dadd4482ef8fcc16bccc384ba89cc7d069c88f821548d9647"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/ldclabs/ic-panda/releases/download/2.2.3/dmsg-linux-arm64", using: :nounzip
      sha256 "b767beab6e4c8cd29627e0c0cf732ce498f222d05d0bd67e90b0aa12de5b72f7"
    end
    on_intel do
      url "https://github.com/ldclabs/ic-panda/releases/download/2.2.3/dmsg-linux-x86_64", using: :nounzip
      sha256 "322c891f4378821c79d6e557e4d0760e87f56237906ced63afec9b648fd3168f"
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
