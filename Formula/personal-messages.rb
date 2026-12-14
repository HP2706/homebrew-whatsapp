class PersonalMessages < Formula
  desc "Search WhatsApp, iMessage and SMS from ChatGPT and Claude Desktop"
  homepage "https://github.com/HansPeter-tenfifty/personal-messages"
  url "https://github.com/HansPeter-tenfifty/personal-messages/releases/download/v0.1.12/Personal-Messages-macOS-Apple-Silicon-cli.tar.gz"
  version "0.1.12"
  sha256 "3f636fe2e701a07cf5350b681b3d057f59ba79d5d8ffc8e18273c409ae7aabb9"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :ventura

  def install
    libexec.install "python", "whatsapp-bridge", "whatsapp-mcp-server",
                    ".agents", "plugins", "Start WhatsApp.command", "LICENSE"
    (bin/"personal-messages").write_env_script libexec/"Start WhatsApp.command",
                                           WHATSAPP_INSTALL_ROOT: opt_libexec.to_s
    bin.install_symlink "personal-messages" => "messages-bridge"
    bin.install_symlink "personal-messages" => "whatsapp-bridge"
  end

  def caveats
    <<~EOS
      Run personal-messages start to pair WhatsApp.
      For ChatGPT Work, run personal-messages register-chatgpt.
      For Claude Desktop, download the extension from the setup guide.
      https://github.com/HansPeter-tenfifty/personal-messages#set-up-on-a-mac

      Run personal-messages setup-imessage to enable Apple Messages and contact names on macOS 14 or later.
      Run personal-messages update to upgrade. Use personal-messages stop before uninstalling.
    EOS
  end

  test do
    system libexec/"python/bin/python3", "-B", "-c", "import mcp, requests, sqlite3, ssl"
    %w[personal-messages messages-bridge whatsapp-bridge].each do |command|
      assert_match "WhatsApp sync is", shell_output("#{bin}/#{command} status")
    end
  end
end
