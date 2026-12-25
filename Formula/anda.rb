class Anda < Formula
  desc "Local AI agent with a long-term memory brain"
  homepage "https://github.com/ldclabs/anda-bot"
  url "https://github.com/ldclabs/anda-bot/releases/download/v0.17.1/anda-macos-arm64", using: :nounzip
  sha256 "35eab9e8cfcb7642d13fa08a860402400d83febbaf2c650bf4ee15942c58cbd3"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    resource "anda_launcher" do
      url "https://github.com/ldclabs/anda-bot/releases/download/v0.17.1/anda_launcher-macos-arm64", using: :nounzip
      sha256 "2a1b9c5eba89c4665ba3da29c4e65ddc05f8c1eb7eaee71c3601125c0ad7e965"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ldclabs/anda-bot/releases/download/v0.17.1/anda-linux-arm64", using: :nounzip
      sha256 "2165369898ca76f431f21ad0d6dd8e565359921b5d07b919a7b39d0b8fb6e4ea"
    end
    on_intel do
      url "https://github.com/ldclabs/anda-bot/releases/download/v0.17.1/anda-linux-x86_64", using: :nounzip
      sha256 "0bb311fac4de6436f7f6238e17c96fd688a1336e8795b39b515d6bad124756be"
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
