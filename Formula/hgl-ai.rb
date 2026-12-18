# frozen_string_literal: true

# Installs the hgl-ai command line from its release archives.
# Rendered by `hgl-ai gh tap formula` from packaging/hgl-ai.rb.tmpl in hhenson/hgl-ai.
class HglAi < Formula
  desc "Coordination tooling for a mixed fleet of coding agents"
  homepage "https://github.com/hhenson/hgl-ai"
  url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.11/hgl-ai-2026.12.11-aarch64-apple-darwin.tar.gz"
  sha256 "83d6f50cee90b2362dd0673610506ead232832f842f034b23d4c4b6e9efa7648"
  license "MIT"

  depends_on "git"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.11/hgl-ai-2026.12.11-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9119612864613c143ea9a5b22aa9efd82ffeef6b7ab7836ab96c3477d29498b8"
    end
    on_intel do
      url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.11/hgl-ai-2026.12.11-x86_64-unknown-linux-musl.tar.gz"
      sha256 "afd75a8887b881fcbba08da623b2acd9c13792923b1edafe7e5ad9482439cc48"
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
