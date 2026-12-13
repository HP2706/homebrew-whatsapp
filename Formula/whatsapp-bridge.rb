class WhatsappBridge < Formula
  desc "Local WhatsApp bridge for finding chats and messages"
  homepage "https://github.com/HansPeter-tenfifty/whatsapp-mcp"
  url "https://github.com/HansPeter-tenfifty/whatsapp-mcp/releases/download/v0.1.3/WhatsApp-Bridge-macOS-Apple-Silicon-cli.tar.gz"
  version "0.1.3"
  sha256 "d54de784bf3c5cf0b781add8f15e51b1e97d333ba5e302b7eabe57441ecf31eb"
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
      Use whatsapp-bridge stop before uninstalling.
    EOS
  end

  test do
    system libexec/"python/bin/python3", "-B", "-c", "import mcp, requests, sqlite3, ssl"
    assert_match "WhatsApp sync is", shell_output("#{bin}/whatsapp-bridge status")
  end
end
