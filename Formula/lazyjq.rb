class Lazyjq < Formula
  desc "A lazygit-style terminal UI to explore JSON with jq"
  homepage "https://github.com/davidnussio/lazyjq"
  version "0.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/davidnussio/lazyjq/releases/download/v0.5.0/lazyjq-aarch64-apple-darwin.tar.xz"
      sha256 "11813cc234d1fa85e5a585f880d667bccecc20e4222d6194f47bd88e73118b60"
    end
    if Hardware::CPU.intel?
      url "https://github.com/davidnussio/lazyjq/releases/download/v0.5.0/lazyjq-x86_64-apple-darwin.tar.xz"
      sha256 "2250602a12b686506b43ac3b65daa93a4087a8e823ddd274657c03e16c4c744b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/davidnussio/lazyjq/releases/download/v0.5.0/lazyjq-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "502e04d9b33d77e4b05b07d173d175a27ce42ecf6bd33407f8dae8d4c0b3b397"
    end
    if Hardware::CPU.intel?
      url "https://github.com/davidnussio/lazyjq/releases/download/v0.5.0/lazyjq-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "876803f95e63352ed2c409d4edbce9cdcbb8af32b83235126e2aab5abf3731ac"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":              {},
    "aarch64-unknown-linux-gnu":         {},
    "armv7-unknown-linux-gnueabihf":     {},
    "x86_64-apple-darwin":               {},
    "x86_64-pc-windows-gnu":             {},
    "x86_64-unknown-linux-gnu":          {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "lazyjq"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "lazyjq"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "lazyjq"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "lazyjq"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
