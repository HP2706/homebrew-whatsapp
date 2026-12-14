# Personal Messages for Homebrew

Connect WhatsApp, iMessage and SMS to ChatGPT and Claude Desktop on an Apple Silicon Mac.

[Follow the setup guide](https://github.com/HansPeter-tenfifty/personal-messages#set-up-on-a-mac) for Homebrew installation, pairing and desktop app setup.

```sh
brew tap hanspeter-tenfifty/personal-messages
brew trust --formula hanspeter-tenfifty/personal-messages/personal-messages
brew install hanspeter-tenfifty/personal-messages/personal-messages
personal-messages start
```

Scan the QR code in WhatsApp under **Linked Devices → Link a Device**. Both desktop apps use the same pairing.

On macOS 14 or later, run `personal-messages setup-imessage` to enable Apple Messages and contact names.

If you installed from the previous tap, follow the [migration steps](https://github.com/HansPeter-tenfifty/personal-messages#update-an-existing-installation) to keep your pairing and history.
