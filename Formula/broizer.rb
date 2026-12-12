class Broizer < Formula
  desc "Figma-style comments on your running web app for coding agents"
  homepage "https://github.com/licht1stein/broizer"
  url "https://github.com/licht1stein/broizer/archive/refs/tags/v0.3.4.tar.gz"
  sha256 "c7f8909414001e9d8c973881235110987fb2d0a1503399b4d6407c6511fc8901"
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
