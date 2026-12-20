class Anda < Formula
  desc "Local AI agent with a long-term memory brain"
  homepage "https://github.com/ldclabs/anda-bot"
  url "https://github.com/ldclabs/anda-bot/releases/download/v0.16.6/anda-macos-arm64", using: :nounzip
  sha256 "4ab0d39c0f3bd4e6df414b1b966bc06dea6ca636c18cd6c3dd9acca8d8d758a9"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    resource "anda_launcher" do
      url "https://github.com/ldclabs/anda-bot/releases/download/v0.16.6/anda_launcher-macos-arm64", using: :nounzip
      sha256 "e745807e8c79f951f68730f98c3a1889d448504143f27f3af6778b49e7a4f4eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ldclabs/anda-bot/releases/download/v0.16.6/anda-linux-arm64", using: :nounzip
      sha256 "d06c9a336f6ef3d5fbd64903822073f4a641f968627c4507eeaeba594aa4a2c6"
    end
    on_intel do
      url "https://github.com/ldclabs/anda-bot/releases/download/v0.16.6/anda-linux-x86_64", using: :nounzip
      sha256 "b9626006b1f01cfc00b4bb913bee1d6238bcc282d149073b738408d07b34b2e2"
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
