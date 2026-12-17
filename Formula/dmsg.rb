class Dmsg < Formula
  desc "CLI and daemon for the private dMsg workspace and its agents"
  homepage "https://dmsg.net/"
  url "https://github.com/ldclabs/ic-panda/releases/download/2.2.5/dmsg-macos-arm64", using: :nounzip
  sha256 "1a2aa5cbbc478df92c15c059dceb316b0c4bae22b5b54cef48cf0d2d8f45f7f0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/ldclabs/ic-panda/releases/download/2.2.5/dmsg-linux-arm64", using: :nounzip
      sha256 "24209b457dab68a83e5fa5aa02d8058e11de4ef4b130df7767c5fc7fc228af4b"
    end
    on_intel do
      url "https://github.com/ldclabs/ic-panda/releases/download/2.2.5/dmsg-linux-x86_64", using: :nounzip
      sha256 "760a67b51daf0a95e17e74a968c5cd35d4540f57461da13027b2baf4c731ec5b"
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
