class WhatsappBridge < Formula
  desc "Search WhatsApp, iMessage and SMS from ChatGPT and Claude Desktop"
  homepage "https://github.com/HansPeter-tenfifty/whatsapp-mcp"
  url "https://github.com/HansPeter-tenfifty/whatsapp-mcp/releases/download/v0.1.9/WhatsApp-Bridge-macOS-Apple-Silicon-cli.tar.gz"
  version "0.1.9"
  sha256 "ae794b15e399b90cb8477e0bf6066e6137edfa0abc16475d6064842cefcc45be"
  license "MIT"
  revision 1

  depends_on arch: :arm64
  depends_on macos: :ventura

  def install
    libexec.install "python", "whatsapp-bridge", "whatsapp-mcp-server",
                    ".agents", "plugins", "Start WhatsApp.command", "LICENSE"
    (bin/"whatsapp-bridge").write_env_script libexec/"Start WhatsApp.command",
                                           WHATSAPP_INSTALL_ROOT: opt_libexec.to_s
    bin.install_symlink "whatsapp-bridge" => "messages-bridge"
  end

  def caveats
    <<~EOS
      Run messages-bridge start to pair WhatsApp.
      For ChatGPT Work, run messages-bridge register-chatgpt.
      For Claude Desktop, download the extension from the setup guide.
      https://github.com/HansPeter-tenfifty/whatsapp-mcp#set-up-on-a-mac

      Run messages-bridge setup-imessage to enable Apple Messages and contact names on macOS 14 or later.
      Run messages-bridge update to upgrade. Use messages-bridge stop before uninstalling.
    EOS
  end

  test do
    system libexec/"python/bin/python3", "-B", "-c", "import mcp, requests, sqlite3, ssl"
    %w[messages-bridge whatsapp-bridge].each do |command|
      assert_match "WhatsApp sync is", shell_output("#{bin}/#{command} status")
    end
  end
end
