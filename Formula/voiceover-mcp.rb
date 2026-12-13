require "cgi"

class VoiceoverMcp < Formula
  desc "Run AccessLint VoiceOver MCP from a macOS desktop session"
  homepage "https://github.com/AccessLint/screenreaders"
  url "https://github.com/AccessLint/screenreaders/releases/download/voiceover-mcp-v0.2.2/voiceover-mcp-0.2.2-darwin-arm64.tgz"
  version "0.2.2"
  sha256 "b19406a4e08ca53c561fd7c5b52bd4274b9358bf2665a161d06c783acf1fab40"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :golden_gate
  depends_on "node@24"
  depends_on "cloudflared"

  def install
    node = Formula["node@24"].opt_bin/"node"
    cli = opt_libexec/"packages/voiceover-mcp/lib/cli.js"
    config = etc/"voiceover-mcp"
    log = var/"log/voiceover-mcp.log"
    config.mkpath
    log.dirname.mkpath
    template = Pathname("deploy/homebrew.mxcl.voiceover-mcp.plist.in").read
    {
      "@NODE@" => node, "@CLI@" => cli, "@CLOUDFLARED@" => Formula["cloudflared"].opt_bin/"cloudflared", "@LOG@" => log
    }.each { |key, value| template.gsub!(key, CGI.escapeHTML(value.to_s)) }
    File.write(config/"homebrew.mxcl.voiceover-mcp.plist", template)
    libexec.install "node_modules", "packages"

    (bin/"voiceover-mcp").write <<~SH
      #!/bin/sh
      exec "#{node}" "#{cli}" "$@"
    SH
  end

  service do
    run [Formula["node@24"].opt_bin/"node",
         opt_libexec/"packages/voiceover-mcp/lib/cli.js",
         "serve"]
    environment_variables VOICEOVER_CLOUDFLARED: Formula["cloudflared"].opt_bin/"cloudflared"
    keep_alive successful_exit: false
    stop_timeout 60
    log_path var/"log/voiceover-mcp.log"
    error_log_path var/"log/voiceover-mcp.log"
  end

  test do
    assert_match "voiceover-mcp serve", shell_output("#{bin}/voiceover-mcp --help")
  end
end
