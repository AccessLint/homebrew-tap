class VoiceoverVm < Formula
  desc "Provision a Tart VM for AccessLint VoiceOver"
  homepage "https://github.com/AccessLint/screenreaders"
  url "https://github.com/AccessLint/screenreaders/archive/97dc81b9d637609c0cb0f26e678ccea71903f7db.tar.gz"
  version "0.3.0"
  sha256 "383f524fefea6eb86fb25675e11ca33e51f6b93108537ff29422526a80a956c7"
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
