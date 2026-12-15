# frozen_string_literal: true

# Installs the hgl-ai command line from its release archives.
# Rendered by `hgl-ai gh tap formula` from packaging/hgl-ai.rb.tmpl in hhenson/hgl-ai.
class HglAi < Formula
  desc "Coordination tooling for a mixed fleet of coding agents"
  homepage "https://github.com/hhenson/hgl-ai"
  url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.10/hgl-ai-2026.12.10-aarch64-apple-darwin.tar.gz"
  sha256 "9256131de9eaaed4e66fb6b8f61a21a54b86b605ca37e198ea08e25b42c7dfbb"
  license "MIT"

  depends_on "git"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.10/hgl-ai-2026.12.10-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1dda7508e5fdc110ad61e1e0c9d079f04c4057fe3a4425c740338099f590cac7"
    end
    on_intel do
      url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.10/hgl-ai-2026.12.10-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1651b5d815422e8e7fd642593fde5245df61886c4a6bb0310ad1f60c1f87848c"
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
