class JiraCli < Formula
  desc "Jira Cloud CLI with keyring-backed auth and Markdown-to-ADF workflows"
  homepage "https://github.com/Rana-Faraz/jira-cli"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Rana-Faraz/jira-cli/releases/download/v0.1.0/jira-cli-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "cbe07af8cfd8bc8e22d91b100d0cea02954d5ecfb74ce73102f16346eabdc0c5"
    else
      url "https://github.com/Rana-Faraz/jira-cli/releases/download/v0.1.0/jira-cli-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "3ef176834d87af70ceca05af98e3e82feb4df4d8804531573e403ee4d908760f"
    end
  end

  on_linux do
    url "https://github.com/Rana-Faraz/jira-cli/releases/download/v0.1.0/jira-cli-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "f0283e4d2c9333610c2c06bf3293a28733531651adb1589227b91815eab9a756"
  end

  def install
    bin.install "jira"
    prefix.install "README.md"
    prefix.install "LICENSE"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jira version").strip
  end
end
