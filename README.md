# Protectorate Homebrew tap

```sh
brew install protectoratehq/tap/coop
brew install --cask protectoratehq/tap/coop-app
brew install protectoratehq/tap/emisar-mcp
```

- `coop` installs the [co:op](https://coop.dryga.com/) command-line tool for macOS and Linux, with
  its man page and Bash and Zsh completions. `brew upgrade coop` updates it.
- `coop-app` installs the co:op desktop app for macOS 13 or later on Apple silicon, and links the
  `coop` it carries for use in a terminal. The app updates itself. Install either `coop` or
  `coop-app`: both link `coop`.
- `emisar-mcp` installs the [Emisar](https://emisar.dev/) MCP bridge and command-line client for
  macOS and Linux. Run `emisar-mcp connect` once to sign in and configure your MCP clients.

If Homebrew refuses the tap as untrusted, run `brew trust protectoratehq/tap` first.
