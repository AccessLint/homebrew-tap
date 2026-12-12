class VoiceoverVm < Formula
  desc "Provision a Tart VM for AccessLint VoiceOver"
  homepage "https://github.com/AccessLint/screenreaders"
  url "https://github.com/AccessLint/screenreaders/archive/90270646b765bf6522af4879d06cbb8fe69fa632.tar.gz"
  version "0.2.0"
  sha256 "c241100b8db9b014b554d949e3113e7f2420e9ed78470354086d5ed993f263fd"
  license "MIT"

  depends_on arch: :arm64
  depends_on "openai/tools/tart"

  def install
    deploy = buildpath/"deploy"
    deploy = buildpath/"packages/voiceover-mcp/deploy" unless deploy.directory?
    libexec.install deploy/"provision-tart.sh" => "voiceover-vm"
    libexec.install deploy/"install-archive.sh"
    bin.write_exec_script libexec/"voiceover-vm"
  end

  test do
    assert_match "voiceover-vm setup", shell_output("#{bin}/voiceover-vm --help")
  end
end
