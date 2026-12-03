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
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.9.1/cmduse-0.9.1-aarch64-apple-darwin.tar.gz"
      sha256 "0bfebbe6a5eef4a3de08fa5918b6b321aad52d3a39a046309ccc8be3a4fc9e3c"
    end

    on_intel do
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.9.1/cmduse-0.9.1-x86_64-apple-darwin.tar.gz"
      sha256 "2ebb785a385f36f25dbb6d55871ba14d249636416ba1d0dc5c50ec5f23575045"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.9.1/cmduse-0.9.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fd37ad7caafb068899a614af21dbccb132b55941c1e0a53f62038dc0289d8908"
    end

    on_intel do
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.9.1/cmduse-0.9.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0f6dd2d5e0bd6388f7eac90a19406b4a108359fa2e1d2cf802a673cbafb6f782"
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
