class Crust < Formula
  desc "Bun-native desktop app framework: system WebView, no Rust, no Chromium"
  homepage "https://github.com/JeffreyJYZ/crust"
  license "MIT"

  on_macos do
    url "https://github.com/JeffreyJYZ/crust/archive/refs/tags/v0.2.49.tar.gz"
    sha256 "7c30fbb6eae87f8fd6af6c3cf07a8fd100507bc2bbbd558344e97bbe559af2a1"
  end

  # Linux uses the standalone executable attached to the same tag. It is a bare ELF file,
  # not an archive, so there is nothing to unpack; `install` below makes it executable.
  # These digests come from the published release assets and must be refreshed at every
  # tag (CI uploads the binaries after the tap PR opens -- see that PR's body).
  on_linux do
    on_arm do
      url "https://github.com/JeffreyJYZ/crust/releases/download/v0.2.49/crust-0.2.49-linux-arm64"
      sha256 "c4ff156edaa1e6ff2cec7ed39af9d3f87e50d20a51a678f6e91e4ea0a2c77f86"
    end
    on_intel do
      url "https://github.com/JeffreyJYZ/crust/releases/download/v0.2.49/crust-0.2.49-linux-x64"
      sha256 "020666d4fb989db1b3f7069091cef5c22d49eed4929ef7b784c5011f55d2b507"
    end
  end

  # On macOS crust is TypeScript that Bun runs, and its runtime compiles the bundled .c
  # shim at launch with the TinyCC inside Bun, so there is nothing to build or bottle.
  # The Linux branch installs the compiled equivalent instead. Bun is the prerequisite
  # for a scaffolded app on both platforms, the way a Python tool depends on python.
  depends_on "bun"
  on_macos do
    depends_on macos: :ventura # WKWebView APIs crust uses, and the apps it builds target 13.0
  end

  def install
    if OS.mac?
      # The repo root is the package root: crust resolves templates/ and the .c shim
      # relative to its own source, so the layout has to stay intact. research/,
      # examples/ and site/ are repo furniture, not part of an install.
      libexec.install "src", "templates", "package.json", "tsconfig.json", "README.md"
      (bin/"crust").write <<~SH
        #!/bin/bash
        exec "#{Formula["bun"].opt_bin}/bun" "#{libexec}/src/cli/index.ts" "$@"
      SH
      chmod 0755, bin/"crust"
    else
      # Homebrew detects 0.2.23 from both the tag archive and the asset name, so the
      # version comes from the active URL without declaring it twice.
      asset = "crust-#{version}-linux-#{Hardware::CPU.arm? ? "arm64" : "x64"}"
      bin.install asset => "crust"
      chmod 0755, bin/"crust"
    end
  end

  def caveats
    if OS.mac?
      <<~EOS
        crust builds and signs macOS apps, so it needs the Xcode command line tools:
          xcode-select --install

        Start an app:
          crust init my-app --react     # or --next, or no flag for plain HTML
          cd my-app && bun install && crust dev
      EOS
    else
      <<~EOS
        Building a Linux app needs GTK3 and WebKitGTK; see
          https://github.com/JeffreyJYZ/crust/blob/main/site/app/docs/reference/platforms/page.mdx

        Start an app:
          crust init my-app --react     # or --next, or no flag for plain HTML
          cd my-app && bun install && crust dev
      EOS
    end
  end

  test do
    assert_match "0.2.49", shell_output("#{bin}/crust --version")
    assert_match "crust init", shell_output("#{bin}/crust --help")
    # init reads the shipped templates through the package root, so this is the
    # check that the install layout is complete rather than merely present.
    system bin/"crust", "init", "probe", "--react", dir: testpath
    assert_predicate testpath/"probe/crust.config.ts", :exist?
    assert_predicate testpath/"probe/src/main.tsx", :exist?
  end
end
