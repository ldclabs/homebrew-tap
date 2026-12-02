class Dmsg < Formula
  desc "CLI and daemon for the private dMsg workspace and its agents"
  homepage "https://dmsg.net/"
  url "https://github.com/ldclabs/ic-panda/releases/download/2.0.0/dmsg-macos-arm64", using: :nounzip
  sha256 "35d3415b834241fbf5c065dec22e3ee1d06653f1eed418b354ef79bf504bd196"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/ldclabs/ic-panda/releases/download/2.0.0/dmsg-linux-arm64", using: :nounzip
      sha256 "ed1e90252a53462e0c093373e8b6d8f6d5ba448430aa2d6fc5f96f95b0d5e9f4"
    end
    on_intel do
      url "https://github.com/ldclabs/ic-panda/releases/download/2.0.0/dmsg-linux-x86_64", using: :nounzip
      sha256 "dd986e21df4e9875004906fa13601fda99ae1265c6564d8bbbf2792de71f359f"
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
