class DockerCredentialCredentialsOne < Formula
  desc "Docker credential helper backed by Credentials.one zero-knowledge vault"
  homepage "https://credentials.one"
  version "1.0.9"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/credentials-one/docker/releases/download/v1.0.9/docker-credential-credentials-one_1.0.9_darwin_arm64.tar.gz"
      sha256 "b51646c6d88ca795eb47b711c2ad879b4f701e3a2b69c6a804782c586ce3ff41"
    else
      url "https://github.com/credentials-one/docker/releases/download/v1.0.9/docker-credential-credentials-one_1.0.9_darwin_amd64.tar.gz"
      sha256 "6968d78ff4e57a403db6987f401350af07bf6e8e5ba699969e805b710cfd58dd"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/credentials-one/docker/releases/download/v1.0.9/docker-credential-credentials-one_1.0.9_linux_arm64.tar.gz"
      sha256 "7d82e45d17728237eb579c189090b94c8abb60bfadc154e41bf3b1071ec482cf"
    else
      url "https://github.com/credentials-one/docker/releases/download/v1.0.9/docker-credential-credentials-one_1.0.9_linux_amd64.tar.gz"
      sha256 "925762c30fbd32e10daeed3c637b25740ed66cc706b2de495a38e64eb0ab0587"
    end
  end

  def install
    bin.install "docker-credential-credentials-one"
  end

  test do
    assert_match "credentials-one", shell_output("#{bin}/docker-credential-credentials-one version")
  end
end
