# frozen_string_literal: true

# Installs the published HGL bundle with its SDK.
class Hgl < Formula
  desc "Compiler for the HGL language"
  homepage "https://github.com/hhenson/hgl-compiler"
  if OS.linux?
    url "https://github.com/hhenson/hgl-compiler/releases/download/2026.12.11/hgl-2026.12.11-linux-x86_64.tar.gz"
    sha256 "0925d5668018923adf125769f2a9f4761b7f3d42290d3fa9d2412d9f08078e35"
  else
    url "https://github.com/hhenson/hgl-compiler/releases/download/2026.12.11/hgl-2026.12.11-macos-arm64.tar.gz"
    sha256 "6f87b69d12ec2f4ceaca52f3033b75c84a5765b8ce66a1c4bcc68429ecd9637a"
  end
  license "MIT"

  bottle do
    root_url "https://github.com/hhenson/hgl-compiler/releases/download/2026.12.11"
    sha256 cellar: :any, arm64_tahoe: "cd6658f09e39019aead3deade946ac488d4fa788e6426d1fd26e5d09a6c1a8d8"
  end

  depends_on "cmake"
  depends_on "ninja"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe
  end

  on_linux do
    depends_on arch: :x86_64
  end

  def install
    if OS.linux? && OS::Linux::Glibc.system_version < Version.new("2.43")
      odie "The Linux HGL release requires system glibc 2.43 or later. Use Ubuntu 26.04 LTS."
    end

    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/hgl"
    return unless OS.mac?

    # hgl-debug installs into a keg of its own. Link its debug libraries, and the
    # symbol file of each library here, through its opt path, which follows its
    # upgrades. The links lead nowhere until it is installed. They are made with
    # ln_sf: install_symlink resolves the opt path to a versioned keg when
    # hgl-debug is already installed.
    debug = HOMEBREW_PREFIX/"opt/hgl-debug/libexec/libexec"
    links = { libexec/"libexec" => [debug/"hgraph-debug"] }
    %w[hgraph-sdk hgraph-deps].each do |prefix|
      lib = libexec/"libexec"/prefix/"lib"
      links[lib] = lib.glob("*.dylib").reject(&:symlink?).map do |dylib|
        debug/prefix/"lib/#{File.basename(dylib.dylib_id)}.dSYM"
      end
    end
    links.each do |dir, targets|
      targets.each { |target| ln_sf target.relative_path_from(dir), dir/target.basename }
    end
  end

  def caveats
    if OS.linux?
      <<~EOS
        This release supports x86-64 Ubuntu 26.04 LTS with system glibc 2.43 and libstdc++.
        Running HGL programs on the C++ target requires Ubuntu's g++-15.
      EOS
    else
      <<~EOS
        This release requires macOS 26 or later on Apple silicon.
        Running HGL programs on the C++ target requires Apple Clang 21 or later.
      EOS
    end
  end

  test do
    ENV.delete("HGL_HGRAPH_SDK")
    ENV.delete("HGL_HGRAPH_DEPS")
    ENV["HGL_NATIVE_CACHE"] = (testpath/"native-cache").to_s
    ENV["CXX"] = "/usr/bin/g++-15" if OS.linux?

    assert_match "hgl #{version}", shell_output("#{bin}/hgl --version")
    (testpath/"smoke.hgl").write <<~HGL
      module smoke.formula

      const fn add_one(value: i64) -> i64 => value + 1

      test bundled_sdk {
          assert add_one(2) == 3
      }
    HGL
    system bin/"hgl", "check", "smoke.hgl"
    assert_match "passed   executable  smoke.formula::bundled_sdk",
                 shell_output("#{bin}/hgl test --target hgraph smoke.hgl")
  end
end
