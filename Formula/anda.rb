class Anda < Formula
  desc "Local AI agent with a long-term memory brain"
  homepage "https://github.com/ldclabs/anda-bot"
  url "https://github.com/ldclabs/anda-bot/releases/download/v0.16.4/anda-macos-arm64", using: :nounzip
  sha256 "115cb6ac548ef4b64225a8bb4692dab4de9a7e92e4c1c13ef60c62e92362e5fa"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    resource "anda_launcher" do
      url "https://github.com/ldclabs/anda-bot/releases/download/v0.16.4/anda_launcher-macos-arm64", using: :nounzip
      sha256 "186ddb53b09ea8c93f867b99b302ea9b65b5fdd38839156d9047b8ea573042c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ldclabs/anda-bot/releases/download/v0.16.4/anda-linux-arm64", using: :nounzip
      sha256 "6c884c93aa44038827542efb858bb7b9e2f7118b1573eb1c66114e6720f636f2"
    end
    on_intel do
      url "https://github.com/ldclabs/anda-bot/releases/download/v0.16.4/anda-linux-x86_64", using: :nounzip
      sha256 "89987189301dee74fe780d85a160fb75dd5e5262255b2c57d087dbbb130363f9"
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
