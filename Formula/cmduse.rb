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
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.8.9/cmduse-0.8.9-aarch64-apple-darwin.tar.gz"
      sha256 "1db1b37dc012111906bd1e7de70829c326bac272117565c16c0897c884045d1d"
    end

    on_intel do
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.8.9/cmduse-0.8.9-x86_64-apple-darwin.tar.gz"
      sha256 "17ed4ec8e7b2b4f505b71d5865966a6e8aab4c60bf65dfa23f4d7e8912c6edd2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.8.9/cmduse-0.8.9-aarch64-unknown-linux-musl.tar.gz"
      sha256 "099dc6dfcef2658dcfa103f69a449e525c7a8ab3e2626bff41453af2acdfd7f5"
    end

    on_intel do
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.8.9/cmduse-0.8.9-x86_64-unknown-linux-musl.tar.gz"
      sha256 "72a59195867a950a97b351de1aebc332403c291a6d744a3c59da2fd98219aee9"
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
