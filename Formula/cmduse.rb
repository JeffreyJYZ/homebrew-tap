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
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.9.2/cmduse-0.9.2-aarch64-apple-darwin.tar.gz"
      sha256 "b22b6a86e933366ab05136af9f35b8192c064bb10e93ab99540b243cab5a6fe2"
    end

    on_intel do
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.9.2/cmduse-0.9.2-x86_64-apple-darwin.tar.gz"
      sha256 "c45da6db704f081eac1723eeb65c761e79aeefb5efb7c4f1cd3492d53c1e27a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.9.2/cmduse-0.9.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c489584944894357dd234666f3570b7f51539fea691990c7baefe914daf55021"
    end

    on_intel do
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.9.2/cmduse-0.9.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b571c1ba22d4b5253e2e5aa573efc7fc764be1ff50e8ff0b1f7fea7e3269c919"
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
