# Messages Bridge for Homebrew

Connect WhatsApp, iMessage and SMS to ChatGPT and Claude Desktop on an Apple Silicon Mac.

[Follow the setup guide](https://github.com/HansPeter-tenfifty/whatsapp-mcp#set-up-on-a-mac) for Homebrew installation, pairing and desktop app setup.

```sh
brew install HP2706/whatsapp/messages-bridge
messages-bridge start
```

Scan the QR code in WhatsApp under **Linked Devices → Link a Device**. Both desktop apps use the same pairing.

On macOS 14 or later, run `messages-bridge setup-imessage` to enable Apple Messages and contact names.

Existing users can run `brew update && whatsapp-bridge update` to get the new command. Both command names use the same installation, pairing and history.
