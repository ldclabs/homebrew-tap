class Dmsg < Formula
  desc "CLI and daemon for the private dMsg workspace and its agents"
  homepage "https://dmsg.net/"
  url "https://github.com/ldclabs/ic-panda/releases/download/2.1.1/dmsg-macos-arm64", using: :nounzip
  sha256 "33b365d69a4bff293a98d7f682bd063884ee1245f61057df6e4da78c702e64e7"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/ldclabs/ic-panda/releases/download/2.1.1/dmsg-linux-arm64", using: :nounzip
      sha256 "9c82747d1cc9e562d9909bb9788537047bb600930143deae231359bbb9491627"
    end
    on_intel do
      url "https://github.com/ldclabs/ic-panda/releases/download/2.1.1/dmsg-linux-x86_64", using: :nounzip
      sha256 "21da9c2d22242ae0a3699388bcaa6f9000e509f90ba5c63e0f88e7075d13778d"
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
