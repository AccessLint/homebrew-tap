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

Use `voiceover-vm` 0.3.0 or later on the host and `voiceover-mcp` 0.2.0 or later in the guest. On a new installation, prepare the template once and follow the permission prompts.

```sh
brew install accesslint/tap/voiceover-vm
voiceover-vm setup
voiceover-vm doctor
```

The template stays on your Mac. Keep it free of personal data, browser sign-ins and enrollment credentials.

Install [VoiceOver in Tart](https://github.com/AccessLint/skills/tree/main/plugins/voiceover-tart) from the AccessLint marketplace. Both plugins invoke `voiceover-vm mcp`, which starts or reuses the local clone and sends requests over stdio without enrollment or a tunnel.

Give your agent any HTTP or HTTPS URL that Safari can reach from the guest. After verified cleanup you can open a different URL on the same connection. Keep credentials out of URLs. The guest’s `localhost` refers to the VM itself.

### Upgrade an existing local template

The new plugin ignores previously saved URLs. Any local client can request pages on networks reachable from the guest. Use the [direct stdio configuration](https://github.com/AccessLint/screenreaders/blob/main/packages/voiceover-mcp/MAINTENANCE.md#configure-a-named-local-guest) with `--test-url` to restrict a client to one exact page.

Close active sessions and wait for verified cleanup. Update the host CLI and template, then refresh the working clone. Reset saves the previous clone as a backup.

```sh
brew update
brew upgrade accesslint/tap/voiceover-vm
voiceover-vm update
voiceover-vm reset
voiceover-vm doctor
```

### Manage the VM

Use `voiceover-vm start` to start the working VM in advance and `voiceover-vm stop` after closing the session.

For manually managed guests, `voiceover-vm --local voiceover-local` still installs the worker. See the [client configuration](https://github.com/AccessLint/screenreaders/blob/main/packages/voiceover-mcp/MAINTENANCE.md#configure-a-named-local-guest) for the direct Tart command.

## Guest permissions

Start VoiceOver in the guest. In VoiceOver Utility, enable **Allow VoiceOver to be controlled with AppleScript**. Grant **AccessLint VoiceOver Observer** Accessibility and Automation for VoiceOver when prompted. On macOS 27.2, the guest calls Accessibility **Device Control and Data Access**.

For an existing dedicated Mac, install `accesslint/tap/voiceover-mcp` as the desktop user and follow the [worker setup guide](https://github.com/AccessLint/screenreaders/blob/main/packages/voiceover-mcp/README.md#enroll-an-existing-mac-directly).
