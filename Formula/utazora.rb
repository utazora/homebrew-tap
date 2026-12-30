class Utazora < Formula
  desc "One chat room for all your AIs"
  homepage "https://utazora.com/"
  url "https://github.com/utazora/utazora/archive/refs/tags/v0.7.1.tar.gz"
  sha256 "35bb64cc299094ea38de9e50d4ae650cdffc3a54c0d216ada9ecd2008d20dd06"
  license "MIT"
  version_scheme 1

  depends_on "node"

  def install
    libexec.install %w[
      cli.mjs
      mcp-stdio.mjs
      package.json
      src
      scripts
      commands
      GEMINI.md
      gemini-extension.json
      README.md
      LICENSE
    ]

    { "utazora" => "cli.mjs", "agent-hub" => "cli.mjs", "agent-hub-mcp" => "mcp-stdio.mjs" }.each do |name, file|
      (bin/name).write <<~EOS
        #!/bin/bash
        exec "#{Formula["node"].opt_bin}/node" --no-warnings "#{libexec}/#{file}" "$@"
      EOS
      chmod 0755, bin/name
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/utazora --version")
    assert_match version.to_s, shell_output("#{bin}/agent-hub --version")
  end
end
