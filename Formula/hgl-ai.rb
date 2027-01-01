# frozen_string_literal: true

# Installs the hgl-ai command line and its units from the release archives.
# Rendered by ci/tap-formula.sh from packaging/hgl-ai.rb.tmpl in hhenson/hgl-ai.
class HglAi < Formula
  desc "Coordination tooling for a mixed fleet of coding agents"
  homepage "https://github.com/hhenson/hgl-ai"
  url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.13/hgl-ai-2026.12.13-aarch64-apple-darwin.tar.gz"
  sha256 "a35389d8d29c2caae3a7d2a28a5bd388641d1bb08563ddbf6264a170c36897f7"
  license "MIT"

  depends_on "git"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.13/hgl-ai-2026.12.13-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6f03fa5ffbbcde47a173b7c4f7a12fb06bfa12f4fdebbca7d5835340ec725f2b"
    end
    on_intel do
      url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.13/hgl-ai-2026.12.13-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c9a858eabb6fdbe03d15abce01b4c530386a9e148845b5e5a903e432212fffca"
    end
  end

  def install
    libexec.install Dir["*"]
    # The front finds its units beside itself, and macOS names a program by the link that
    # started it. So a script starts it, not a link.
    bin.write_exec_script libexec/"bin/hgl-ai"
  end

  def caveats
    <<~EOS
      The programs and their unit.toml files, which `hgl-ai install stage` takes, are in
        #{opt_libexec}/units
      Setting up a host:
        hgl-ai help install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hgl-ai --version")
    assert_match "install", shell_output("#{bin}/hgl-ai help install")
  end
end
