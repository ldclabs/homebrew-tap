class Anda < Formula
  desc "Local AI agent with a long-term memory brain"
  homepage "https://github.com/ldclabs/anda-bot"
  url "https://github.com/ldclabs/anda-bot/releases/download/v0.16.7/anda-macos-arm64", using: :nounzip
  sha256 "59787a97e3e30ab7aba907efc4cecbcd0a62e1a45212f399b54b554de7bbeab2"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    resource "anda_launcher" do
      url "https://github.com/ldclabs/anda-bot/releases/download/v0.16.7/anda_launcher-macos-arm64", using: :nounzip
      sha256 "a0d65d3087781727c5c040364ce60740e72561dc7a5669a37e3d40e9c5336b98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ldclabs/anda-bot/releases/download/v0.16.7/anda-linux-arm64", using: :nounzip
      sha256 "f92279a2074ebf97bd740eb7e69b9c4deb7b3bc7c755168dc96ec9880e4903bf"
    end
    on_intel do
      url "https://github.com/ldclabs/anda-bot/releases/download/v0.16.7/anda-linux-x86_64", using: :nounzip
      sha256 "c482364565afec9867b4a942f377d0ae315930ebc812fcf3086bf87fa3d831fd"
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
