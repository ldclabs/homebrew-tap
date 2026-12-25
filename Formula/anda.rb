class Anda < Formula
  desc "Local AI agent with a long-term memory brain"
  homepage "https://github.com/ldclabs/anda-bot"
  url "https://github.com/ldclabs/anda-bot/releases/download/v0.17.0/anda-macos-arm64", using: :nounzip
  sha256 "335af35097b5a0a3d0117f97f8c2fe358d4034d9f058027718a70ee3ca52d615"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    resource "anda_launcher" do
      url "https://github.com/ldclabs/anda-bot/releases/download/v0.17.0/anda_launcher-macos-arm64", using: :nounzip
      sha256 "f1c1bd11df38e841e836f6a0470c54ba7df6732df7df467e63ca9f5f51c0d29c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ldclabs/anda-bot/releases/download/v0.17.0/anda-linux-arm64", using: :nounzip
      sha256 "bb87321506f133c4c0af43fb5481c077f9df93981746b69b1ee1f9b7c715d0d9"
    end
    on_intel do
      url "https://github.com/ldclabs/anda-bot/releases/download/v0.17.0/anda-linux-x86_64", using: :nounzip
      sha256 "a7173bc106f477df4c4e74063e5580582090dd95791b936bbb26b89a588e2a73"
    end
  end

  def install
    binary = Dir["anda-*"].first
    chmod 0755, binary
    bin.install binary => "anda"

    if OS.mac?
      resource("anda_launcher").stage do
        launcher = Dir["anda_launcher-*"].first
        chmod 0755, launcher
        bin.install launcher => "anda_launcher"
      end
    end
  end

  def caveats
    lines = [
      "Homebrew does not write runtime files into ~/.anda during install.",
      "To install or refresh curated skills, run:",
      "  anda update --skills",
      "",
      "After upgrading an already running daemon, restart it to use the new binary:",
      "  anda restart",
    ]

    if OS.mac?
      lines += [
        "",
        "The tray, chat window and settings are in Anda Desktop, which uses this anda:",
        "  brew install --cask ldclabs/tap/anda-desktop",
        "anda_launcher only retires the old Anda Bot menu bar launcher and will be removed.",
      ]
    end

    lines.join("\n")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/anda --version")
    assert_path_exists bin/"anda_launcher" if OS.mac?
  end
end
