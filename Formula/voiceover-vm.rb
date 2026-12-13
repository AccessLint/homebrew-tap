class VoiceoverVm < Formula
  desc "Provision a Tart VM for AccessLint VoiceOver"
  homepage "https://github.com/AccessLint/screenreaders"
  url "https://github.com/AccessLint/screenreaders/releases/download/voiceover-vm-v0.6.1/voiceover-vm-0.6.1-darwin-arm64.tgz"
  version "0.6.1"
  sha256 "f3b3129e3fd17e302700a71e4b931958c6c14b83b32bb91cc5267acd5391dceb"
  license "MIT"

  depends_on arch: :arm64
  depends_on "openai/tools/tart"
  depends_on "node"

  def install
    libexec.install "deploy/voiceover-vm", "deploy/provision-tart.sh", "deploy/install-archive.sh"
    libexec.install "packages/voiceover-mcp/lib/tart-mcp.cjs"
    libexec.install "deploy/session.html"
    bin.write_exec_script libexec/"voiceover-vm"
  end

  test do
    help = shell_output("#{bin}/voiceover-vm --help")
    assert_match "voiceover-vm setup", help
    assert_match "voiceover-vm forward PORT", help
    assert_match "Usage: voiceover-vm forward", shell_output("#{bin}/voiceover-vm forward 0 2>&1", 1)
  end
end
