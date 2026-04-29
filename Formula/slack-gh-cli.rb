require "language/node"

class SlackGhCli < Formula
  desc "Local-first Slack Desktop CLI for user workflows"
  homepage "https://github.com/Rana-Faraz/slack-gh-cli"
  url "https://github.com/Rana-Faraz/slack-gh-cli/releases/download/v1.0.0/slack-gh-cli-1.0.0.tgz"
  sha256 "2e3f746243a1af388daf1996ce106372a3e6eb79d1d8f9f96ee411ef053d535f"
  license "MIT"

  depends_on "node@22"

  def install
    libexec.install Dir["*"]

    cd libexec do
      system Formula["node@22"].opt_bin/"npm", "install", "--omit=dev", "--ignore-scripts", "--no-audit", "--no-fund"
    end

    chmod 0755, libexec/"dist/index.js"
    bin.install_symlink libexec/"dist/index.js" => "slack"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slack --version")
  end
end
