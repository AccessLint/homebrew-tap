# AccessLint Homebrew tap

Run Safari and VoiceOver in a macOS 27 Tart VM on an Apple silicon Mac. Run Homebrew and VM commands on the host Mac.

## Local MCP

Local sessions need no AccessLint account, tunnel, or Xcode installation.

### Connect your client

Install [VoiceOver Lab](https://github.com/AccessLint/skills/tree/main/plugins/voiceover-lab) from the AccessLint marketplace. If you already added the marketplace, refresh it before installing.

**Codex**

```sh
codex plugin marketplace add AccessLint/skills
codex plugin add voiceover-lab@accesslint
```

**Claude Code**

```sh
claude plugin marketplace add AccessLint/skills
claude plugin install voiceover-lab@accesslint
```

Choose setup after installation or ask the agent in a local chat.

> Set up VoiceOver Lab on this Mac and verify VoiceOver in Safari.

The setup skill installs missing packages, prepares a reusable template and checks the working VM. [Approve permissions in the guest](#guest-permissions) when prompted. Then [test a page](#test-a-page). To prepare the VM manually, follow the steps below.

### Install Tart and the host CLI

Add the OpenAI tap first so Homebrew can find Tart and Softnet. The full formula names [limit trust to the packages you install](https://docs.brew.sh/Tap-Trust#installing-from-a-tap). Warnings about unrelated taps require no action for this setup.

```sh
brew tap openai/tools
brew install openai/tools/softnet openai/tools/tart
brew install accesslint/tap/voiceover-vm
```

Run `voiceover-vm` 0.5.2 or later in an interactive terminal. Setup creates a reusable template, installs the signed worker in the guest, enables Safari WebDriver and starts VoiceOver.

```sh
voiceover-vm setup
```

### Guest permissions

**If the VM asks for a password**, enter `admin` unless you changed the VM password. The [default username](https://tart.run/quick-start/#ssh-access) is also `admin`. Never enter your Mac’s login password in the VM.

Complete any missing approvals in the VM. For a direct hosted install, turn on VoiceOver manually first.

1. Allow **AccessLint VoiceOver Observer** to control VoiceOver when macOS asks.
2. In **System Settings → Privacy & Security**, grant the observer **Accessibility** access (**Device Control and Data Access** on macOS 27.2).
3. In **VoiceOver Utility → General**, enable **Allow VoiceOver to be controlled with AppleScript**. Setup opens the utility if the observer has permission but cannot read VoiceOver.

Setup shuts down the template once the observer can read the VoiceOver cursor. If setup times out, run `voiceover-vm setup` again to resume.

Keep the template free of personal data, sign-ins, and enrollment credentials. Each working VM copies the guest account.

### Check the working VM

```sh
voiceover-vm doctor
```

The first check starts a working clone of the approved template. It verifies the worker and observer permissions without opening Safari. If macOS prompts again, grant access in the clone and rerun `voiceover-vm doctor`.

### Test a page

Reconnect VoiceOver Lab or start a new local chat. Choose an HTTP or HTTPS page that Safari can reach from inside the VM. Keep credentials out of URLs. For a development server on your Mac, [forward its port](#test-a-development-server-on-your-mac).

> Open https://example.com/ with VoiceOver. Read the current item, move forward once, and report what VoiceOver says at each step. Close the session and confirm cleanup.

With `voiceover-vm` 0.5.3 or later, the plugin lists tools on your Mac and starts or reuses the working VM when you open a session. After verified cleanup, open a different page on the same connection or run `voiceover-vm stop` to shut down the working VM.

### Test a development server on your Mac

Start your app on the Mac and run the following command in a separate terminal. Replace 3000 with your app’s port.

```sh
voiceover-vm forward 3000
```

The command starts or reuses the local VM. Complete any SSH prompts for the guest’s `admin` account and leave the terminal open. Ask VoiceOver Lab to open `http://127.0.0.1:3000/` with VoiceOver. Press Ctrl-C to stop forwarding and leave the VM running.

### Upgrade the host CLI

To get the startup fix in `voiceover-vm` 0.5.3, run these commands on your Mac and reconnect VoiceOver Lab. Homebrew installs Node.js if needed. You can keep your existing template and working VM.

```sh
brew update
brew upgrade accesslint/tap/voiceover-vm
```

### Upgrade an existing local template

VoiceOver Lab accepts a URL per session. Any local client can request pages on networks reachable from the guest. Use the [direct stdio configuration](https://github.com/AccessLint/screenreaders/blob/main/packages/voiceover-mcp/MAINTENANCE.md#configure-a-named-local-guest) with `--test-url` to restrict a client to one exact page.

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
- [Connect a hosted VM](https://github.com/AccessLint/screenreaders/blob/main/packages/voiceover-mcp/README.md#use-the-hosted-mcp) to the AccessLint MCP connector.
