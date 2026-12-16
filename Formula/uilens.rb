class Uilens < Formula
  desc "Non-invasive proxy for live FPS, element picking, and frontend forensics"
  homepage "https://github.com/ylang-ylang/uilens"
  url "https://github.com/ylang-ylang/uilens/releases/download/v0.3.0/uilens-v0.3.0.tar.gz"
  sha256 "aa51b9253af7dfcbfae070563a4d526606e90b62ddd8264ca989d845cfeeb058"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "dist", "package.json", "README.md", "LICENSE"

    node = Formula["node"].opt_bin/"node"
    (bin/"uilens").write <<~SH
      #!/bin/bash
      exec "#{node}" "#{libexec}/dist/cli.js" "$@"
    SH
    chmod 0755, bin/"uilens"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/uilens --version")
    assert_match "uilens wrap", shell_output("#{bin}/uilens --help")
  end
end
