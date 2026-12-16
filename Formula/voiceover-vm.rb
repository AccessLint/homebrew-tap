class VoiceoverVm < Formula
  desc "Provision a Tart VM for AccessLint VoiceOver"
  homepage "https://github.com/AccessLint/screen-reader-lab"
  url "https://github.com/AccessLint/screen-reader-lab/releases/download/voiceover-vm-v0.8.2/voiceover-vm-0.8.2-darwin-arm64.tgz"
  version "0.8.2"
  sha256 "6367856fdb68d0b12044a996e53e39be81adfd806507f4e4d250de133be4bdc0"
  license "MIT"

  deprecate! date: "2026-12-16", because: "is now bundled with Screen Reader Lab"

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
