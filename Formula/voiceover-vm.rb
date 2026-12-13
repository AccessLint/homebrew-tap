class VoiceoverVm < Formula
  desc "Provision a Tart VM for AccessLint VoiceOver"
  homepage "https://github.com/AccessLint/screenreaders"
  url "https://github.com/AccessLint/screenreaders/releases/download/voiceover-vm-v0.8.1/voiceover-vm-0.8.1-darwin-arm64.tgz"
  version "0.8.1"
  sha256 "3cb12b8f284aae13474692bad027b528759e0b798766b049ca7127aee04f4823"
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
