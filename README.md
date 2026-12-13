# WhatsApp Bridge for Homebrew

Install the prebuilt bridge on an Apple Silicon Mac with Homebrew.

```sh
brew install hp2706/whatsapp/whatsapp-bridge
whatsapp-bridge setup-chatgpt
```

Scan the QR code using Linked Devices in WhatsApp on your phone. Restart ChatGPT Desktop and open **Work → Plugins → WhatsApp Local → WhatsApp Bridge → Install**.

To pause background sync, run `whatsapp-bridge stop`.

Run `whatsapp-bridge update` for future Homebrew upgrades. The bridge keeps its local message history and WhatsApp pairing. On macOS 14 or later, `whatsapp-bridge setup-imessage` enables Apple Messages.
