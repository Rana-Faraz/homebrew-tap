class JiraCli < Formula
  desc "Jira Cloud CLI with keyring-backed auth and Markdown-to-ADF workflows"
  homepage "https://github.com/Rana-Faraz/jira-cli"
  version "0.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Rana-Faraz/jira-cli/releases/download/v0.1.1/jira-cli-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "afb7cf177d50e15333d25ffcbddcfaa5f38ed625668aca7cfbe93f863da1d307"
    else
      url "https://github.com/Rana-Faraz/jira-cli/releases/download/v0.1.1/jira-cli-v0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "06a49bb7d538ba54bf0a2d9b688039fa6856fac0c7153839b9d820b1a03d02f9"
    end
  end

  on_linux do
    url "https://github.com/Rana-Faraz/jira-cli/releases/download/v0.1.1/jira-cli-v0.1.1-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "9c02361b0b76255620acc1b4ba2964f7212fed7b526be6cb32a00b9f26c3a2e7"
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
