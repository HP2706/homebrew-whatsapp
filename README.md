# Personal Messages for Homebrew

Connect WhatsApp, iMessage and SMS to ChatGPT and Claude Desktop on an Apple Silicon Mac.

[Follow the setup guide](https://github.com/HansPeter-tenfifty/personal-messages#set-up-on-a-mac) for Homebrew installation, pairing and desktop app setup.

```sh
brew install HP2706/whatsapp/personal-messages
personal-messages start
```

Scan the QR code in WhatsApp under **Linked Devices → Link a Device**. Both desktop apps use the same pairing.

On macOS 14 or later, run `personal-messages setup-imessage` to enable Apple Messages and contact names.

Existing users can run `brew update && whatsapp-bridge update` to get the new command. The old commands `messages-bridge` and `whatsapp-bridge` use the same installation, pairing and history.
