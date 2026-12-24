class Wander < Formula
  desc "Decentralized VPS monitoring and node fleet CLI"
  homepage "https://github.com/ylang-ylang/wander-cli"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ylang-ylang/wander-cli/releases/download/v0.1.0/wander_0.1.0_darwin_arm64.tar.gz"
      sha256 "4c39ef57d20705cc0b9e6a93552e35726ca02a062405e2247e77028844ff5bb2"
    end
    on_intel do
      url "https://github.com/ylang-ylang/wander-cli/releases/download/v0.1.0/wander_0.1.0_darwin_amd64.tar.gz"
      sha256 "43b7c2480e97ad713372448984f4c9fa48c554baa281b5f02827a6209319126e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ylang-ylang/wander-cli/releases/download/v0.1.0/wander_0.1.0_linux_arm64.tar.gz"
      sha256 "6a6816fb4b018b28026f5adaf496b5bb835189c9c5ecd8ede0c83a9bebb46544"
    end
    on_intel do
      url "https://github.com/ylang-ylang/wander-cli/releases/download/v0.1.0/wander_0.1.0_linux_amd64.tar.gz"
      sha256 "c42f1402b841fe3b2404fbbe850483b393408e1f8303b83d6ed93ae5d6cf263f"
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
           "--name", "us1", "--type", "vps", "--host", "203.0.113.10"
    assert_path_exists cfg/"secrets/us1.basic.json"
    out = testpath/"rendered"
    system bin/"wander", "--config", cfg, "vps", "mon", "render", "all", "--out", out
    assert_path_exists out/"us1/compose.yaml"
    assert_path_exists out/"us1/gate.py"
    assert_path_exists out/"us1/Caddyfile"
  end
end
