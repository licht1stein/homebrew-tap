class Broizer < Formula
  desc "Figma-style comments on your running web app for coding agents"
  homepage "https://github.com/licht1stein/broizer"
  url "https://github.com/licht1stein/broizer/archive/refs/tags/v0.3.1.tar.gz"
  sha256 "a07a91897b649b9ef6219f8f554a7c85f01c5fef932f674af09b871c0e5f2f0c"
  license "Apache-2.0"
  head "https://github.com/licht1stein/broizer.git", branch: "main"

  depends_on "node"

  def install
    libexec.install %w[
      package.json
      package-lock.json
      src
      client
      extension
      plugin
      .claude-plugin
      README.md
      LICENSE
      NOTICE
    ]

    cd libexec do
      system "npm", "ci", "--omit=dev", "--omit=optional", "--no-audit", "--no-fund"
    end

    (bin/"broizer").write <<~EOS
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{opt_libexec}/src/cli.js" "$@"
    EOS
  end

  def caveats
    <<~EOS
      Start the background daemon and register broizer MCP for your coding agents:
        broizer setup

      Load the Chrome extension:
        broizer extension

      Optional (Playwright browser control):
        broizer setup --browser
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/broizer --version")
    assert_match "broizer setup", shell_output("#{bin}/broizer --help")
  end
end
