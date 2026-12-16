class Envsec < Formula
  desc "Secure environment secrets management using native OS credential stores"
  homepage "https://github.com/davidnussio/envsec"
  version "1.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/davidnussio/envsec/releases/download/v1.3.0/envsec-darwin-arm64.tar.gz"
      sha256 "7bb27a923babb3fd1e294bc286425949258acbb636067957b8b1c44526af8a33"
    end
    on_intel do
      url "https://github.com/davidnussio/envsec/releases/download/v1.3.0/envsec-darwin-x64.tar.gz"
      sha256 "7575ac4576295f54a95aae6fcf4bd8f6768da5a23fc4e1a893995777aafad681"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/davidnussio/envsec/releases/download/v1.3.0/envsec-linux-arm64.tar.gz"
      sha256 "d60d67fd9509087d927d0b5484f1b2521be017b00d02e6eb37e0b7df5b4a9b8a"
    end
    on_intel do
      url "https://github.com/davidnussio/envsec/releases/download/v1.3.0/envsec-linux-x64.tar.gz"
      sha256 "b75ccf5aee35a0d84dfa09c559a7fa2e6959c92148d423fe70a4f159b7a27bd2"
    end
  end

  def install
    bin.install "envsec"
    generate_completions_from_executable(bin/"envsec", "--completions", shells: [:bash, :zsh, :fish])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/envsec --version")
    shell_output("ENVSEC_DB=#{testpath}/store.sqlite #{bin}/envsec cmd list")
  end
end
