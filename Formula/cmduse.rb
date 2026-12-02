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
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.8.10/cmduse-0.8.10-aarch64-apple-darwin.tar.gz"
      sha256 "15c1ee3b319d6fe8f59eab4daf892178b615202a97a927795297eda2238ff229"
    end

    on_intel do
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.8.10/cmduse-0.8.10-x86_64-apple-darwin.tar.gz"
      sha256 "f2ae90d7665ab3a911bbdd6419457bb787a54495b1762c283bfff8bf41bbeb2e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.8.10/cmduse-0.8.10-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5e070377698f23e655fdb52775747a10b1102d5c1afc7064c32a3234573e5fb8"
    end

    on_intel do
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.8.10/cmduse-0.8.10-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f3516e61c709411bee3f296024a8cce97a317cb361193b44b1cc70d4495e5783"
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
