class DockerCredentialCredentialsOne < Formula
  desc "Docker credential helper backed by Credentials.one zero-knowledge vault"
  homepage "https://credentials.one"
  version "1.0.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/credentials-one/docker/releases/download/v1.0.0/docker-credential-credentials-one_1.0.0_darwin_arm64.tar.gz"
      sha256 "e228d89b88abedb706f96668fd06a84760a849e07fc2748c607704d2f9067e4f"
    else
      url "https://github.com/credentials-one/docker/releases/download/v1.0.0/docker-credential-credentials-one_1.0.0_darwin_amd64.tar.gz"
      sha256 "808b426c8abf3184b92d70241a8dd1cd83abe43bb7d2de86720fb748aef9ab93"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/credentials-one/docker/releases/download/v1.0.0/docker-credential-credentials-one_1.0.0_linux_arm64.tar.gz"
      sha256 "933877a43b05437878831ce3ce04c76c1ab7a65d056512cc2019578fba85d60b"
    else
      url "https://github.com/credentials-one/docker/releases/download/v1.0.0/docker-credential-credentials-one_1.0.0_linux_amd64.tar.gz"
      sha256 "757c4badb025b5d11c876d207edfa7516ca7e3893832a3337ff6a11780747bd0"
    end
  end

  def install
    bin.install "docker-credential-credentials-one"
  end

  test do
    assert_match "credentials-one", shell_output("#{bin}/docker-credential-credentials-one version")
  end
end
