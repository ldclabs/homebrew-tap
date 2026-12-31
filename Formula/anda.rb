class Anda < Formula
  desc "Local AI agent with a long-term memory brain"
  homepage "https://github.com/ldclabs/anda-bot"
  url "https://github.com/ldclabs/anda-bot/releases/download/v0.18.0/anda-macos-arm64", using: :nounzip
  sha256 "3b732b8fdfb23dd584ee39cbd19730f382fc134113f2c738b1a9fb0882a48d0a"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    resource "anda_launcher" do
      url "https://github.com/ldclabs/anda-bot/releases/download/v0.18.0/anda_launcher-macos-arm64", using: :nounzip
      sha256 "bbf0d8cd245ba184440fa728247111fc3d992acfd792a2bdced6b7ae1de231cb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ldclabs/anda-bot/releases/download/v0.18.0/anda-linux-arm64", using: :nounzip
      sha256 "420a38244efcdee70cc34928c62967181253d1b6a557141220b50a3f080ae5c3"
    end
    on_intel do
      url "https://github.com/ldclabs/anda-bot/releases/download/v0.18.0/anda-linux-x86_64", using: :nounzip
      sha256 "2b391d9664ee4c769f74e2c25de7a24a145b61e096f513ba20050cd862d08d86"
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
