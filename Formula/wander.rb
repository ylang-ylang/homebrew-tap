class Wander < Formula
  desc "Modular decentralized VPS infrastructure and monitoring CLI"
  homepage "https://github.com/ylang-ylang/wander-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ylang-ylang/wander-cli/releases/download/v0.3.0/wander_0.3.0_darwin_arm64.tar.gz"
      sha256 "2269e6c6b63974ea36d4bd3d01481b6336ce1022d860133f9b5dd041958ef95b"
    end
    on_intel do
      url "https://github.com/ylang-ylang/wander-cli/releases/download/v0.3.0/wander_0.3.0_darwin_amd64.tar.gz"
      sha256 "3f75387d239c8c35f9aff0865f283dacf1eebc907ea75e31bec9aec7ce91a5ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ylang-ylang/wander-cli/releases/download/v0.3.0/wander_0.3.0_linux_arm64.tar.gz"
      sha256 "63558a6da84aadcc30cc96bd2db44026c78cbe47ac9efcbdbc42b2408eaffdfd"
    end
    on_intel do
      url "https://github.com/ylang-ylang/wander-cli/releases/download/v0.3.0/wander_0.3.0_linux_amd64.tar.gz"
      sha256 "56bcfded9c566a8e3f067aebf14fd1b2cf86b5b3ea9874d65cc1f48e90d271f9"
    end
  end

  def install
    bin.install "wander"
  end

  test do
    assert_match "wander #{version}", shell_output("#{bin}/wander version")
    cfg = testpath/"wander-config"
    system bin/"wander", "init", "--dir", cfg, "--domain", "example.com"
    assert_path_exists cfg/"wander.toml"
    system bin/"wander", "--config", cfg, "node", "add",
           "--name", "us1", "--type", "vps", "--host", "203.0.113.10",
           "--modules", "base,ingress,proxy,security,monitor"
    assert_path_exists cfg/"secrets/us1.basic.json"
    out = testpath/"rendered"
    system bin/"wander", "--config", cfg, "vps", "render", "all", "--out", out
    assert_path_exists out/"us1/base/wander-fw.nft"
    assert_path_exists out/"us1/ingress/haproxy.cfg"
    assert_path_exists out/"us1/proxy/xray/config.json"
    assert_path_exists out/"us1/security/compose.yaml"
    assert_path_exists out/"us1/monitor/compose.yaml"
    mon_out = testpath/"rendered-mon"
    system bin/"wander", "--config", cfg, "vps", "mon", "render", "all", "--out", mon_out
    assert_path_exists mon_out/"us1/compose.yaml"
    assert_path_exists mon_out/"us1/gate.py"
  end
end
