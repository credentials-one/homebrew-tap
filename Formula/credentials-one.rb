class CredentialsOne < Formula
  desc "Cross-platform zero-knowledge secrets CLI for Credentials.one"
  homepage "https://credentials.one"
  url "https://registry.npmjs.org/credentials-one/-/credentials-one-1.0.9.tgz"
  sha256 "9e6091b8add66fb2690f3c89a4f6e6b0456362b65c2ec9ab49f0fcaf1e9f8357"
  license "Apache-2.0"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "1.0.9", shell_output("#{bin}/credentials-one --version")
  end
end
