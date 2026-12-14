# frozen_string_literal: true

# Installs the hgl-ai command line from its release archives.
# Rendered by `hgl-ai gh tap formula` from packaging/hgl-ai.rb.tmpl in hhenson/hgl-ai.
class HglAi < Formula
  desc "Coordination tooling for a mixed fleet of coding agents"
  homepage "https://github.com/hhenson/hgl-ai"
  url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.9/hgl-ai-2026.12.9-aarch64-apple-darwin.tar.gz"
  sha256 "0db4646f2b469b356e5735e3d42c1b39842cd4a3906cdb1a7e8ffa4f0895383d"
  license "MIT"

  depends_on "git"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.9/hgl-ai-2026.12.9-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d734027581722af997a00b7adbf2571ab8cc697e67ccbe62ab6b834a3b74e671"
    end
    on_intel do
      url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.9/hgl-ai-2026.12.9-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7ae6ca2ea0231a6d8755771be68eeea484b3aebd473dadfcfb880b20b96704f1"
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
