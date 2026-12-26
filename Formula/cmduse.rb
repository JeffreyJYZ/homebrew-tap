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
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.9.4/cmduse-0.9.4-aarch64-apple-darwin.tar.gz"
      sha256 "c93bd5b44171a92b3e55ca33cfa6e16c5bdf5bc9065edee546c91336f23b72ec"
    end

    on_intel do
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.9.4/cmduse-0.9.4-x86_64-apple-darwin.tar.gz"
      sha256 "6303e26236bf249e7858d805cee63dfa96091fd6e3d961f54d22840f0e7336ae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.9.4/cmduse-0.9.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f2cf74adbdec2e5552c55342ecda9601c7ea7cb9ebc00dd9c124524498d444a3"
    end

    on_intel do
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.9.4/cmduse-0.9.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0ffd6ee06b2d02f82455b763d2ad97c0a5f7fbe386e814c98d609537fced500c"
    end
  end

  def install
    bin.install "cmduse", "ocuse", "arkuse", "oduse", "quse", "vuse", "cmdusedev", "ocusedev", "arkusedev", "odusedev", "qusedev", "vusedev"
    man1.install "cmduse.1"
  end

  test do
    assert_match "cmduse", shell_output("#{bin}/cmduse -V")
    assert_match "ocuse", shell_output("#{bin}/ocuse -V")
    assert_match "arkuse", shell_output("#{bin}/arkuse -V")
    assert_match "oduse", shell_output("#{bin}/oduse -V")
  end
end
