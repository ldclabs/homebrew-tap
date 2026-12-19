class Anda < Formula
  desc "Local AI agent with a long-term memory brain"
  homepage "https://github.com/ldclabs/anda-bot"
  url "https://github.com/ldclabs/anda-bot/releases/download/v0.16.5/anda-macos-arm64", using: :nounzip
  sha256 "79ba1f40a36458e5720bdd93696661209f937d5ff02bd7c531c6e89559db6896"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    resource "anda_launcher" do
      url "https://github.com/ldclabs/anda-bot/releases/download/v0.16.5/anda_launcher-macos-arm64", using: :nounzip
      sha256 "860c80413d208d44b3e7638736e4f8be56519ddb6dde98e75ea746f02f86b756"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ldclabs/anda-bot/releases/download/v0.16.5/anda-linux-arm64", using: :nounzip
      sha256 "942a966e935209b301ed9364fedc10509c028b01f73d6fcc9d7347db8cca8a93"
    end
    on_intel do
      url "https://github.com/ldclabs/anda-bot/releases/download/v0.16.5/anda-linux-x86_64", using: :nounzip
      sha256 "7aa8d1e0a5f603a68cc2f0ea103ab6e5280a8e379292a225c0eb834930218313"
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
