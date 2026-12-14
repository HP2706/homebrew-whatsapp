class PersonalMessages < Formula
  desc "Search WhatsApp, iMessage and SMS from ChatGPT and Claude Desktop"
  homepage "https://github.com/HansPeter-tenfifty/personal-messages"
  url "https://github.com/HansPeter-tenfifty/personal-messages/releases/download/v0.1.10/Personal-Messages-macOS-Apple-Silicon-cli.tar.gz"
  version "0.1.10"
  revision 1
  sha256 "44f1c879eae2de7fed5332d19d51ff07676da9b6f4459f856e1ecb52562c17ae"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :ventura

  def install
    if version == "0.1.10"
      inreplace "Start WhatsApp.command", "hp2706/whatsapp/whatsapp-bridge",
                "hanspeter-tenfifty/personal-messages/personal-messages"
    end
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
