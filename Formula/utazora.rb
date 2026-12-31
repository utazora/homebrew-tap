class Utazora < Formula
  desc "One chat room for all your AIs"
  homepage "https://utazora.com/"
  url "https://github.com/utazora/utazora/archive/refs/tags/v0.7.3.tar.gz"
  sha256 "05d949c8c2e8681131b9784bf7ed51b4578f9a29f3e108f7b75ea5aed654dbfc"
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
