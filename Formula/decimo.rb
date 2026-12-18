class Decimo < Formula
  desc "Arbitrary-precision calculator"
  homepage "https://github.com/forfudan/decimo"
  version "0.17.0"
  license "Apache-2.0"

  # The URLs interpolate `version`, so a release bump is the version above
  # and the three checksums below. Each tarball's SHA-256 is published beside
  # it on the release as `<name>.tar.gz.sha256`.
  on_macos do
    on_arm do
      url "https://github.com/forfudan/decimo/releases/download/v#{version}/decimo-#{version}-darwin-arm64.tar.gz"
      sha256 "1473c75142cf9cd5c76cbdd0322d5b71eaa9600e22b0a6a79e4d4344c8df2c2e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/forfudan/decimo/releases/download/v#{version}/decimo-#{version}-linux-x86_64.tar.gz"
      sha256 "21b6e5604162a516fead15864341125f7451bfd22fde7f5a5bb9e9f591126116"
    end
    on_arm do
      url "https://github.com/forfudan/decimo/releases/download/v#{version}/decimo-#{version}-linux-aarch64.tar.gz"
      sha256 "69d08817545fe823c80b15f3fea1290172fc8d0d129294992341b62ea1097359"
    end
  end

  def install
    # Install the binary and the bundled Mojo runtime libs side by side
    # under the formula's prefix. The binary's rpath is set to
    # @executable_path/../lib (macOS) / $ORIGIN/../lib (Linux), so
    # `bin/decimo` will find the dylibs in `lib/` automatically.
    bin.install "bin/decimo"
    lib.install Dir["lib/*"]
    pkgshare.install "README.md", "LICENSE", "NOTICE"
    # Bundle the third-party license texts so users can inspect them
    # via `brew info decimo` / the cellar.
    pkgshare.install "THIRD_PARTY_LICENSES" if Dir.exist?("THIRD_PARTY_LICENSES")
  end

  test do
    # Smoke test: the version flag should mention "decimo".
    assert_match "decimo", shell_output("#{bin}/decimo --version")
  end
end
