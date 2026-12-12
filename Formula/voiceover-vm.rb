class VoiceoverVm < Formula
  desc "Provision a Tart VM for AccessLint VoiceOver"
  homepage "https://github.com/AccessLint/screenreaders"
  url "https://github.com/AccessLint/screenreaders/archive/bebea0edd507f2e25267595e9380b31d5bb4bf36.tar.gz"
  version "0.4.0"
  sha256 "d76965c2d929a58577bd22d42e94ae2ab4c01909fc83848b530b5f33817b03d0"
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
    help = shell_output("#{bin}/voiceover-vm --help")
    assert_match "voiceover-vm setup", help
    assert_match "voiceover-vm forward PORT", help
    assert_match "Usage: voiceover-vm forward", shell_output("#{bin}/voiceover-vm forward 0 2>&1", 1)
  end
end
