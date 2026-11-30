class Cmduse < Formula
  desc "Live Command Code usage dashboard: plan, credits, windows, reports"
  homepage "https://github.com/JeffreyJYZ/cmdcode-tools"
  license "MIT"

  # Prebuilt release assets — no cargo, no Rust toolchain, no compile step.
  # Asset names are a contract shared with `cargo binstall` metadata (see
  # .github/workflows/release.yml in the source repo); Linux uses the musl
  # builds because they run on any distro regardless of glibc version.
  on_macos do
    on_arm do
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.8.8/cmduse-0.8.8-aarch64-apple-darwin.tar.gz"
      sha256 "abeacfa1d4f2ad69959acdad82b0337df9212158420cc60875b5609dc383cdbb"
    end

    on_intel do
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.8.8/cmduse-0.8.8-x86_64-apple-darwin.tar.gz"
      sha256 "15fa792ae174cc9d8628b0f600a51ab549b5068ae4e4d394ce4919a8e10652c7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.8.8/cmduse-0.8.8-aarch64-unknown-linux-musl.tar.gz"
      sha256 "949c667a5dc44b0023a08215d7aaa7e3d1bbd9dc96f30b60ea45b9912cd7a86c"
    end

    on_intel do
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.8.8/cmduse-0.8.8-x86_64-unknown-linux-musl.tar.gz"
      sha256 "90ae5e5cfc862f1e1e0e5104427fc0aa1628b653ab209dacdac775f49c577d48"
    end
  end

  def install
    bin.install "cmduse", "ocuse", "arkuse", "oduse", "cmdusedev", "ocusedev", "arkusedev", "odusedev"
    man1.install "cmduse.1"
  end

  test do
    assert_match "cmduse", shell_output("#{bin}/cmduse -V")
    assert_match "ocuse", shell_output("#{bin}/ocuse -V")
    assert_match "arkuse", shell_output("#{bin}/arkuse -V")
    assert_match "oduse", shell_output("#{bin}/oduse -V")
  end
end
