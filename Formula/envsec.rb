class Envsec < Formula
  desc "Secure environment secrets management using native OS credential stores"
  homepage "https://github.com/davidnussio/envsec"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/davidnussio/envsec/releases/download/v1.2.0/envsec-darwin-arm64.tar.gz"
      sha256 "0d4ceaaaa94628dc8f36b237d2719991a7fe425c00267361defd3bddce985b27"
    end
    on_intel do
      url "https://github.com/davidnussio/envsec/releases/download/v1.2.0/envsec-darwin-x64.tar.gz"
      sha256 "355d7f8ca7667a2900e45cb2060e5b2749f9e8b5b75d2bbde825e44517db039b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/davidnussio/envsec/releases/download/v1.2.0/envsec-linux-arm64.tar.gz"
      sha256 "c0de7e5d6f1bbecaa9df1020e715645132073c8b7a68e535fcaa74415ec9d0ee"
    end
    on_intel do
      url "https://github.com/davidnussio/envsec/releases/download/v1.2.0/envsec-linux-x64.tar.gz"
      sha256 "9b851bdd7fd9c5c4742794c9f6d8a7db76e0a9c7d7aa50b68616357024075197"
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
