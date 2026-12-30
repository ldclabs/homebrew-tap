class Dmsg < Formula
  desc "CLI and daemon for the private dMsg workspace and its agents"
  homepage "https://dmsg.net/"
  url "https://github.com/ldclabs/ic-panda/releases/download/2.4.0/dmsg-macos-arm64", using: :nounzip
  sha256 "51af4c8cc2a065c486784fe9df48ff62255af78389fee55dd6308546b4ff0094"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/ldclabs/ic-panda/releases/download/2.4.0/dmsg-linux-arm64", using: :nounzip
      sha256 "17670ad33f166414d63785d32786091e79e8ae4988f19f979716824f3716cb97"
    end
    on_intel do
      url "https://github.com/ldclabs/ic-panda/releases/download/2.4.0/dmsg-linux-x86_64", using: :nounzip
      sha256 "76dc0c975d0b45270be1af1bef6fb9255314ef19d9d90f6b1efc50473939bf6b"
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
