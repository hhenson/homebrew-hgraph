# frozen_string_literal: true

# Installs the hgl-ai command line from its release archives.
# Rendered by `hgl-ai gh tap formula` from packaging/hgl-ai.rb.tmpl in hhenson/hgl-ai.
class HglAi < Formula
  desc "Coordination tooling for a mixed fleet of coding agents"
  homepage "https://github.com/hhenson/hgl-ai"
  url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.12/hgl-ai-2026.12.12-aarch64-apple-darwin.tar.gz"
  sha256 "ffb4aa3dfee3d232bed780a1b4a817a779ec627d3a954dfdfd28d50633acb299"
  license "MIT"

  depends_on "git"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.12/hgl-ai-2026.12.12-aarch64-unknown-linux-musl.tar.gz"
      sha256 "148a31e300c19e302e94c7420a94b90b2c79b97d70ab85ab6524979adf512e66"
    end
    on_intel do
      url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.12/hgl-ai-2026.12.12-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5700b01aebc58908fafd6937909067c24a3408b1f3c3a82f5a94c7d631edb463"
    end
  end

  def install
    bin.install "hgl-ai"
  end

  def caveats
    <<~EOS
      On the one host that runs the hub (it installs nats-server when it is missing):
        hgl-ai server install
      On every host, the hub's too:
        hgl-ai client install --hub <hub-url-from-server-install> --token-file <token> --host <label>
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hgl-ai --version")
  end
end
