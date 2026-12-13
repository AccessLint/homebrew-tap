# AccessLint Homebrew tap

Test Safari with VoiceOver in a local macOS 27 Tart VM on an Apple silicon Mac. Local sessions require no AccessLint account, tunnel or Xcode installation.

## Local setup

Run these commands in Terminal on the host Mac. Using fully qualified formula names [limits trust to those packages](https://docs.brew.sh/Tap-Trust#installing-from-a-tap).

```sh
brew tap openai/tools
brew install openai/tools/softnet openai/tools/tart
brew install accesslint/tap/voiceover-vm
voiceover-vm setup
```

Setup creates or resumes `accesslint-voiceover-local`, installs the worker, enables Safari WebDriver and starts VoiceOver. [Grant permissions in the VM](https://github.com/AccessLint/screenreaders/blob/main/packages/voiceover-mcp/README.md#grant-permissions-in-the-vm). The default guest password is `admin`. Never enter your Mac’s password in the VM.

After setup verifies the cursor, [install Screen Reader Lab](https://github.com/AccessLint/skills/tree/main/plugins/screen-reader-lab#install-from-the-accesslint-marketplace) in Codex or Claude Code and start a local chat.

> Open https://example.com/ with VoiceOver. Read the current item, move forward once and report both results. Close the session and confirm cleanup.

## Manage the VM

- Run `voiceover-vm setup --preview` to enable live preview and grant Screen Recording in the guest.
- Run `voiceover-vm doctor` to check the worker and permissions without prompting.
- Run `voiceover-vm forward 3000` to test a host server at `http://127.0.0.1:3000/` in the guest. Press Ctrl-C to stop forwarding.
- Run `voiceover-vm stop` after verified cleanup to shut down the guest.

To upgrade the host CLI and guest worker, close active sessions and wait for verified cleanup. Run these commands on the host, then reconnect your client.

```sh
brew upgrade accesslint/tap/voiceover-vm
voiceover-vm setup
```

See [VM maintenance and troubleshooting](https://github.com/AccessLint/screenreaders/blob/main/packages/voiceover-mcp/MAINTENANCE.md#manage-a-local-vm) for startup, recovery and direct connections.

## Hosted MCP

Use a separate Mac or VM. Follow the [hosted worker instructions](https://github.com/AccessLint/screenreaders/blob/main/packages/voiceover-mcp/README.md#use-the-hosted-mcp) to install `accesslint/tap/voiceover-mcp` and run `voiceover-mcp setup` on that desktop.
