class WhatsappBridge < Formula
  desc "Local WhatsApp bridge for finding chats and messages"
  homepage "https://github.com/HansPeter-tenfifty/whatsapp-mcp"
  url "https://github.com/HansPeter-tenfifty/whatsapp-mcp/releases/download/v0.1.9/WhatsApp-Bridge-macOS-Apple-Silicon-cli.tar.gz"
  version "0.1.9"
  sha256 "ae794b15e399b90cb8477e0bf6066e6137edfa0abc16475d6064842cefcc45be"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :ventura

  def install
    libexec.install "python", "whatsapp-bridge", "whatsapp-mcp-server",
                    ".agents", "plugins", "Start WhatsApp.command", "LICENSE"
    (bin/"whatsapp-bridge").write_env_script libexec/"Start WhatsApp.command",
                                           WHATSAPP_INSTALL_ROOT: opt_libexec.to_s
  end

  def caveats
    <<~EOS
      Run whatsapp-bridge setup-chatgpt to pair and add the ChatGPT Work plugin source.
      Run whatsapp-bridge setup-imessage to enable Apple Messages and contact names on macOS 14 or later.
      Run whatsapp-bridge update to upgrade. Use whatsapp-bridge stop before uninstalling.
    EOS
  end

  test do
    system libexec/"python/bin/python3", "-B", "-c", "import mcp, requests, sqlite3, ssl"
    assert_match "WhatsApp sync is", shell_output("#{bin}/whatsapp-bridge status")
  end
end
