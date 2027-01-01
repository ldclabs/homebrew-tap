class Anda < Formula
  desc "Local AI agent with a long-term memory brain"
  homepage "https://github.com/ldclabs/anda-bot"
  url "https://github.com/ldclabs/anda-bot/releases/download/v0.18.2/anda-macos-arm64", using: :nounzip
  sha256 "e8e9e1ad7445de22671a966d8453de63ab55cbd334dfaec8d97c940d30070346"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    resource "anda_launcher" do
      url "https://github.com/ldclabs/anda-bot/releases/download/v0.18.2/anda_launcher-macos-arm64", using: :nounzip
      sha256 "0444a909d73cab82e1b32feb97cf43768ba5f4a22df5ea8d5d73ae11b1d9cf27"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ldclabs/anda-bot/releases/download/v0.18.2/anda-linux-arm64", using: :nounzip
      sha256 "9addf8fa94b8bad55cc9d37e21dc3bee7d00f0708112b955ea2cfe8b24493c1f"
    end
    on_intel do
      url "https://github.com/ldclabs/anda-bot/releases/download/v0.18.2/anda-linux-x86_64", using: :nounzip
      sha256 "66aeeb57ab3ca8139d0ed90778ad01113ab2890850f5f5e997a275e6e3721795"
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
