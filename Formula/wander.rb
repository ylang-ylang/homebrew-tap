class Wander < Formula
  desc "Modular decentralized VPS infrastructure and monitoring CLI"
  homepage "https://github.com/ylang-ylang/wander-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ylang-ylang/wander-cli/releases/download/v0.2.0/wander_0.2.0_darwin_arm64.tar.gz"
      sha256 "190c2e2a509bcd80cb0bc728ff8733b0f9e28d2e1cb9421b2725a23dd4900e53"
    end
    on_intel do
      url "https://github.com/ylang-ylang/wander-cli/releases/download/v0.2.0/wander_0.2.0_darwin_amd64.tar.gz"
      sha256 "528d2caf3ba2cb32eb871fa85133b64fb5f1b1978adf128f0e4415c8841b0aab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ylang-ylang/wander-cli/releases/download/v0.2.0/wander_0.2.0_linux_arm64.tar.gz"
      sha256 "cd2916677fe5cd066d99f5408cf56683da5c020db6c34078151d88c13dd2b918"
    end
    on_intel do
      url "https://github.com/ylang-ylang/wander-cli/releases/download/v0.2.0/wander_0.2.0_linux_amd64.tar.gz"
      sha256 "e2e5d8a5c8d5a6e1086171842288413011d65e89a682920d09bd9468fa69a2af"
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
