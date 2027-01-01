class Anda < Formula
  desc "Local AI agent with a long-term memory brain"
  homepage "https://github.com/ldclabs/anda-bot"
  url "https://github.com/ldclabs/anda-bot/releases/download/v0.18.1/anda-macos-arm64", using: :nounzip
  sha256 "3ff7de4da5a7e49f80179ae0b0640a6ac908d483f868db2d4f352e5ac2c18ee6"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    resource "anda_launcher" do
      url "https://github.com/ldclabs/anda-bot/releases/download/v0.18.1/anda_launcher-macos-arm64", using: :nounzip
      sha256 "873ff67beceb9411f56f27e4b9528d22d7f4ca5464b9cf57207c42d3bfabd30c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ldclabs/anda-bot/releases/download/v0.18.1/anda-linux-arm64", using: :nounzip
      sha256 "ab88d0f9b4213ce0d1d28f33dd8dc3b26f05cef5238d9027d003f29234aeee7c"
    end
    on_intel do
      url "https://github.com/ldclabs/anda-bot/releases/download/v0.18.1/anda-linux-x86_64", using: :nounzip
      sha256 "1028403185578a4aab6639ada074f2d437962957ad9d2a28cb604bebd084b6f2"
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
