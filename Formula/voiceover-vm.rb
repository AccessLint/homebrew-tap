class VoiceoverVm < Formula
  desc "Provision a Tart VM for AccessLint VoiceOver"
  homepage "https://github.com/AccessLint/screenreaders"
  url "https://github.com/AccessLint/screenreaders/releases/download/voiceover-vm-v0.8.0/voiceover-vm-0.8.0-darwin-arm64.tgz"
  version "0.8.0"
  sha256 "8acfa7c220b36920f96d8a14ba68b42d1706f9512648f37adf6e5e94d6ed2da5"
  license "MIT"

  depends_on arch: :arm64
  depends_on "openai/tools/tart"
  depends_on "node"

  def install
    libexec.install "deploy/voiceover-vm", "deploy/provision-tart.sh"
    libexec.install "packages/voiceover-mcp/lib/tart-mcp.cjs"
    libexec.install "deploy/session.html"
    bin.write_exec_script libexec/"voiceover-vm"
  end

  test do
    help = shell_output("#{bin}/voiceover-vm --help")
    assert_match "voiceover-vm setup [--preview]", help
    assert_match "voiceover-vm forward PORT", help
    assert_match "Usage: voiceover-vm forward", shell_output("#{bin}/voiceover-vm forward 0 2>&1", 1)
  end
end
