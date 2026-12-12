# AccessLint Homebrew tap

Run VoiceOver in Safari on a dedicated Apple silicon Mac or in a macOS 27 or later Tart guest.

## Hosted MCP

On a Mac that supports the guest, install the VM provisioner and run it with a new VM name.

```sh
brew install accesslint/tap/voiceover-vm
voiceover-vm accesslint-voiceover
```

Sign in to AccessLint when prompted. Choose a workspace and approve the exact URL that Safari will open. Keep the VM running while you use the [AccessLint MCP connector](https://mcp.accesslint.com/mcp). Hosted enrollment requires beta access.

To start with an approved local template, run `voiceover-vm --from-template my-hosted-mac` with a new VM name. This enrolls only the new clone. If the tunnel check times out after enrollment, run `tart exec my-hosted-mac /opt/homebrew/bin/voiceover-mcp doctor`. Once the guest permissions are ready and DNS has propagated, retry `tart exec my-hosted-mac /opt/homebrew/bin/voiceover-mcp wait`.

## Local Codex and Claude Code plugins

The 0.2.0 host CLI uses the signed 0.1.0 worker in the guest. If you have the older CLI, run `brew update` and `brew upgrade accesslint/tap/voiceover-vm`. For a new installation, run the following commands and follow the permission prompts in the template.

```sh
brew install accesslint/tap/voiceover-vm
voiceover-vm setup
```

The template stays on your Mac. Keep it free of personal data, browser sign-ins and enrollment credentials. The local test URL starts unset. Choose one exact URL reachable from the guest, then check the working clone.

```sh
voiceover-vm configure 'https://staging.example.com/checkout'
voiceover-vm doctor
```

Install [VoiceOver in Tart](https://github.com/AccessLint/skills/tree/main/plugins/voiceover-tart) from the AccessLint marketplace. Both plugins invoke `voiceover-vm mcp`, which starts or reuses the local clone and sends requests over stdio without enrollment or a tunnel. Change the URL with `configure` or remove it with `configure --clear`, then reconnect the plugin.

Use `voiceover-vm start` to start the working VM in advance and `voiceover-vm stop` after closing the session. Run `voiceover-vm update` to update the template worker. Run `voiceover-vm reset` to save the previous clone under a timestamped name and create a new one.

For manually managed guests, `voiceover-vm --local voiceover-local` still installs the worker. See the [client configuration](https://github.com/AccessLint/screenreaders/blob/main/packages/voiceover-mcp/README.md#use-a-local-tart-vm-from-codex-or-claude-code) for the direct Tart command.

## Guest permissions

Start VoiceOver in the guest. In VoiceOver Utility, enable **Allow VoiceOver to be controlled with AppleScript**. Grant **AccessLint VoiceOver Observer** Accessibility and Automation for VoiceOver when prompted. On macOS 27.2, the guest calls Accessibility **Device Control and Data Access**.

For an existing dedicated Mac, install `accesslint/tap/voiceover-mcp` as the desktop user and follow the [worker setup guide](https://github.com/AccessLint/screenreaders/blob/main/packages/voiceover-mcp/README.md#enroll-an-existing-mac-directly).
