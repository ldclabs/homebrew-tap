class Anda < Formula
  desc "Local AI agent with a long-term memory brain"
  homepage "https://github.com/ldclabs/anda-bot"
  url "https://github.com/ldclabs/anda-bot/releases/download/v0.16.3/anda-macos-arm64", using: :nounzip
  sha256 "d1729b0fb3cdd97683736865d558956462d16c01cfb2db0c16cc033b903f72a6"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    resource "anda_launcher" do
      url "https://github.com/ldclabs/anda-bot/releases/download/v0.16.3/anda_launcher-macos-arm64", using: :nounzip
      sha256 "d4701a8583b036e26686dc3082e9dd1622306c78a830aaee65b1c83b16481ed5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ldclabs/anda-bot/releases/download/v0.16.3/anda-linux-arm64", using: :nounzip
      sha256 "e8750edc9da942a94b3daccf22ef76ef2104a752425853b67dc29c6a3a96b6b3"
    end
    on_intel do
      url "https://github.com/ldclabs/anda-bot/releases/download/v0.16.3/anda-linux-x86_64", using: :nounzip
      sha256 "bf34a9fc9a6b723b3c1085e57d1fe816c1f05770c21e52e86702de956084e593"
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
