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
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.9.5/cmduse-0.9.5-aarch64-apple-darwin.tar.gz"
      sha256 "3b20b73ed471fd2a99c8fffd8d298547bc0f509390e9b756bc58ac21e96a099c"
    end

    on_intel do
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.9.5/cmduse-0.9.5-x86_64-apple-darwin.tar.gz"
      sha256 "42f083fe9dfe52fc28ff362cfdc8fc954ffec376da0a7a6d419f23e38051561b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.9.5/cmduse-0.9.5-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d7e714c86fb14387dfad9c083612ea14a8710680117864c72384405d8fb213ac"
    end

    on_intel do
      url "https://github.com/JeffreyJYZ/cmdcode-tools/releases/download/cmduse-v0.9.5/cmduse-0.9.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "41e94c2b5f93e076d1e50f35be395f2fc2f93613a77a0012ee3daf06bb8933e7"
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
