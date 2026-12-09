class CredentialsOne < Formula
  desc "Cross-platform zero-knowledge secrets CLI for Credentials.one"
  homepage "https://credentials.one"
  url "https://github.com/credentials-one/cli/releases/download/v1.0.0/credentials-one-1.0.0.tgz"
  sha256 "649608d2eb4bd6997e7df743195d5385a44d6c256cfef844f18ad42d4258354f"
  license "Apache-2.0"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "1.0.0", shell_output("#{bin}/credentials-one --version")
  end
end
