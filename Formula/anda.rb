class Anda < Formula
  desc "Local AI agent with a long-term memory brain"
  homepage "https://github.com/ldclabs/anda-bot"
  url "https://github.com/ldclabs/anda-bot/releases/download/v0.16.8/anda-macos-arm64", using: :nounzip
  sha256 "77e16ba3a40b8093f66db721ff4d9ec002b45357edbe1202c51396162375409e"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    resource "anda_launcher" do
      url "https://github.com/ldclabs/anda-bot/releases/download/v0.16.8/anda_launcher-macos-arm64", using: :nounzip
      sha256 "147f333b7f793d4a4c08b7af2cef7db6ee5d5990cf2c64e7b263122d21847e04"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ldclabs/anda-bot/releases/download/v0.16.8/anda-linux-arm64", using: :nounzip
      sha256 "d2c63c584ebfd18f61e45df3cfad74adc6e1dd83eb9986e291e1aa3a1eef2d25"
    end
    on_intel do
      url "https://github.com/ldclabs/anda-bot/releases/download/v0.16.8/anda-linux-x86_64", using: :nounzip
      sha256 "14caf8c8cd1b23eaf4e4e330934b95029e8945dedfce19a50483339da5e3ceaf"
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
