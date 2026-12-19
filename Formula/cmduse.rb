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
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.9.3/cmduse-0.9.3-aarch64-apple-darwin.tar.gz"
      sha256 "9c947bd7bd44ce763ef784b124c7026a064510ed9ed9011dbaffb37ecf41ef96"
    end

    on_intel do
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.9.3/cmduse-0.9.3-x86_64-apple-darwin.tar.gz"
      sha256 "30ee446af6f1bd7ada64cc17693bb81634cd886105b660bdc7298de445db5f4f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.9.3/cmduse-0.9.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c27e3d90e7f7af94f746e502a580caf18357ef416ecbd6206c7d88146755ff01"
    end

    on_intel do
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.9.3/cmduse-0.9.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8d8740ee1f010c3c0341fce4f5946d4448b8cf9051012ba706cc16c35a819c98"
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
