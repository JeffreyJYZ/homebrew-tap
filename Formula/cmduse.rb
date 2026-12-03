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
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.9.0/cmduse-0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "fe7bb6d1d45b71f8c68975a307f7c39f5fa0e36c78c8572876b77e2aaf1569d2"
    end

    on_intel do
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.9.0/cmduse-0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "49c28bf00c07ce87dc4f36c4e5860e634bb7afcfa1bb7fbf7622210ad47e45d2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.9.0/cmduse-0.9.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9ae89f25076414f1dd73648e7e11c4d9bdc707a17e958086be4db509ec6ddd11"
    end

    on_intel do
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.9.0/cmduse-0.9.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "15ab070758845907958d86e2972d68e728b3159ddec76d1b005e6cb941060341"
    end
  end

  def install
    bin.install "cmduse", "ocuse", "arkuse", "oduse", "quse", "cmdusedev", "ocusedev", "arkusedev", "odusedev", "qusedev"
    man1.install "cmduse.1"
  end

  test do
    assert_match "cmduse", shell_output("#{bin}/cmduse -V")
    assert_match "ocuse", shell_output("#{bin}/ocuse -V")
    assert_match "arkuse", shell_output("#{bin}/arkuse -V")
    assert_match "oduse", shell_output("#{bin}/oduse -V")
  end
end
