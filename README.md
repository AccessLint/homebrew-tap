# AccessLint Homebrew tap

Run Safari and VoiceOver in a macOS 27 Tart VM on an Apple silicon Mac. Start with Homebrew and either Codex or Claude Code. Run all commands on the host Mac.

## Local MCP

Local sessions need no AccessLint account, tunnel, or Xcode installation.

### Install Tart and the host CLI

```sh
brew install openai/tools/softnet openai/tools/tart accesslint/tap/voiceover-vm
```

Run setup in an interactive terminal. It creates a reusable template, installs the signed worker in the guest and enables Safari WebDriver. Host CLI 0.5.0 and later also start VoiceOver and check for a successful read before saving the template.

```sh
voiceover-vm setup
```

### Guest permissions

**If the VM asks for a password**, enter `admin` unless you changed the VM password. The [default username](https://tart.run/quick-start/#ssh-access) is also `admin`. Never enter your Mac’s login password in the VM. Host CLI 0.5.1 and later show this reminder during interactive setup.

Complete any missing approvals in the VM. For a direct hosted install or a host CLI older than 0.5.0, turn on VoiceOver manually first.

1. Allow **AccessLint VoiceOver Observer** to control VoiceOver when macOS asks.
2. In **System Settings → Privacy & Security**, grant the observer **Accessibility** access (**Device Control and Data Access** on macOS 27.2).
3. In **VoiceOver Utility → General**, enable **Allow VoiceOver to be controlled with AppleScript**. Setup opens the utility if the observer has permission but cannot read VoiceOver.

Setup rechecks automatically and shuts down the template once the read succeeds. If setup times out, run `voiceover-vm setup` again to resume. Older versions may ask you to press Return.

Keep the template free of personal data, sign-ins, and enrollment credentials. Each working VM copies the guest account.

### Check the working VM

Check the host CLI version with `brew list --versions voiceover-vm`.

- **0.2.0** requires a page before the first check. Run `voiceover-vm configure 'https://example.com/'` on the host. To change pages later, repeat the command with the new URL and reconnect your client.
- **0.3.0 or later** lets you choose a page in each session. Skip `configure`. This requires guest worker 0.2.0 or later. For an older worker, [update the template and refresh the clone](#upgrade-an-existing-local-template).

```sh
voiceover-vm doctor
```

The first check starts a working clone of the approved template. It verifies the worker and observer permissions without opening Safari. If macOS prompts again, grant access in the clone and rerun `voiceover-vm doctor`.

### Connect your client

Install [VoiceOver in Tart](https://github.com/AccessLint/skills/tree/main/plugins/voiceover-tart) for your client.

**Codex**

```sh
codex plugin marketplace add AccessLint/skills
codex plugin add voiceover-tart@accesslint
```

**Claude Code**

```sh
claude plugin marketplace add AccessLint/skills
claude plugin install voiceover-tart@accesslint
```

Start a new chat. Choose an HTTP or HTTPS page that Safari can reach from inside the VM. Keep credentials out of URLs. For a development server on your Mac, [forward its port](#test-a-development-server-on-your-mac). On host CLI 0.2.0, use the exact URL you configured.

> Open https://example.com/ with VoiceOver. Read the current item, move forward once, and report what VoiceOver says at each step. Close the session and confirm cleanup.

The plugin runs `voiceover-vm mcp` to start or reuse the working VM over stdio. After cleanup, run `voiceover-vm stop`. With CLI 0.3.0 or later, you can open a different page on the same connection after cleanup.

### Test a development server on your Mac

With host CLI 0.4.0 or later, start your app on the Mac and run the following command in a separate terminal. Replace 3000 with your app’s port.

```sh
voiceover-vm forward 3000
```

The command starts or reuses the local VM. Complete any SSH prompts for the guest’s `admin` account and leave the terminal open. Ask Codex or Claude Code to open `http://127.0.0.1:3000/` with VoiceOver. Press Ctrl-C to stop forwarding and leave the VM running.

If you already have host CLI 0.3.0 and guest worker 0.2.0, run `brew update` and `brew upgrade accesslint/tap/voiceover-vm` to add forwarding. You can keep the existing template and clone.

### Upgrade an existing local template

For the new setup flow, run `brew update` and `brew upgrade accesslint/tap/voiceover-vm`. If setup was interrupted, rerun `voiceover-vm setup`. You can keep a working template and clone with guest worker 0.2.0.

Host CLI 0.3.0 ignores previously saved URLs. Any local client can request pages on networks reachable from the guest. Use the [direct stdio configuration](https://github.com/AccessLint/screenreaders/blob/main/packages/voiceover-mcp/MAINTENANCE.md#configure-a-named-local-guest) with `--test-url` to restrict a client to one exact page.

To upgrade an older guest worker, close active sessions and wait for verified cleanup. Update the host CLI and template, then refresh the working clone. Reset saves the previous clone as a backup.

```sh
brew update
brew upgrade accesslint/tap/voiceover-vm
voiceover-vm update
voiceover-vm reset
voiceover-vm doctor
```

## Hosted MCP

Use a new VM name to make a separate hosted clone from your approved template.

```sh
voiceover-vm --from-template voiceover-hosted
```

If you skipped template setup, [install the host CLI](#install-tart-and-the-host-cli), run `voiceover-vm voiceover-hosted`, and [grant guest permissions](#guest-permissions).

Sign in to AccessLint through the browser link, select a workspace, name the Mac, and approve the exact test URL. Wait for the terminal to report that VoiceOver MCP is reachable. Keep the hosted VM running and connect your client to `https://mcp.accesslint.com/mcp` with the same user and workspace.

```sh
codex mcp add accesslint --url https://mcp.accesslint.com/mcp
```

## Other setups and troubleshooting

- [Manage the local VM](https://github.com/AccessLint/screenreaders/blob/main/packages/voiceover-mcp/MAINTENANCE.md#manage-a-local-vm) to start it early, update the template, or reset the working clone.
- [Configure a named local guest](https://github.com/AccessLint/screenreaders/blob/main/packages/voiceover-mcp/MAINTENANCE.md#configure-a-named-local-guest) for a direct Tart connection.
- [Check a hosted VM](https://github.com/AccessLint/screenreaders/blob/main/packages/voiceover-mcp/MAINTENANCE.md#check-a-hosted-vm) if the tunnel times out.
- [Enroll an existing Mac](https://github.com/AccessLint/screenreaders/blob/main/packages/voiceover-mcp/README.md#enroll-an-existing-mac-directly) with `accesslint/tap/voiceover-mcp`.
