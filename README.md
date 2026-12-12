# AccessLint Homebrew tap

Run VoiceOver in Safari on a dedicated Apple silicon Mac or in a macOS 27 or later Tart guest.

## Hosted MCP

On a Mac that supports the guest, install the VM provisioner and run it with a new VM name.

```sh
brew install accesslint/tap/voiceover-vm
voiceover-vm accesslint-voiceover
```

Sign in to AccessLint when prompted. Choose a workspace and approve the exact URL that Safari will open. Keep the VM running while you use the [AccessLint MCP connector](https://mcp.accesslint.com/mcp). Hosted enrollment requires beta access.

## Local stdio

Use a separate VM for a local Codex or Claude Code connection.

```sh
voiceover-vm --local voiceover-local
```

Local mode skips enrollment and the Cloudflare tunnel. See the [client configuration](https://github.com/AccessLint/screenreaders/blob/main/packages/voiceover-mcp/README.md#use-a-local-tart-vm-from-codex-or-claude-code) for the stdio command and URL scope.

## Guest permissions

Start VoiceOver in the guest. In VoiceOver Utility, enable **Allow VoiceOver to be controlled with AppleScript**. Grant **AccessLint VoiceOver Observer** Accessibility and Automation access when prompted.

For an existing dedicated Mac, install `accesslint/tap/voiceover-mcp` as the desktop user and follow the [worker setup guide](https://github.com/AccessLint/screenreaders/blob/main/packages/voiceover-mcp/README.md#enroll-an-existing-mac-directly).
