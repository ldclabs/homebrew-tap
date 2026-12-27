class Dmsg < Formula
  desc "CLI and daemon for the private dMsg workspace and its agents"
  homepage "https://dmsg.net/"
  url "https://github.com/ldclabs/ic-panda/releases/download/2.3.0/dmsg-macos-arm64", using: :nounzip
  sha256 "381a7a3117068c8bf0ab3a994d4fafc875d6c24ae20919107f1302059a6e24e2"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/ldclabs/ic-panda/releases/download/2.3.0/dmsg-linux-arm64", using: :nounzip
      sha256 "1d55691df62c4118b1430d895e5bae243f80acabfad486f123c6d3feacf20045"
    end
    on_intel do
      url "https://github.com/ldclabs/ic-panda/releases/download/2.3.0/dmsg-linux-x86_64", using: :nounzip
      sha256 "9d0a786452d960c7794a84a7e90e18967524ac40b257a2b036f69bca89b3ec1e"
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
