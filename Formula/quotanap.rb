class Quotanap < Formula
  desc "Quota-aware checkpoint-and-sleep supervisor for Antigravity CLI (agy)"
  homepage "https://github.com/oranmcclintock/quotanap"
  version "0.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/oranmcclintock/quotanap/releases/download/v0.5.0/quotanap-aarch64-apple-darwin.tar.xz"
      sha256 "b1af8904f59b911e5e4515c5a63cbac891c16e7351f6635419b0ad57f6206b7c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/oranmcclintock/quotanap/releases/download/v0.5.0/quotanap-x86_64-apple-darwin.tar.xz"
      sha256 "c12e664921304c18f6c33409415c02c9a55179c1a7e6b302e6486d7dd2d358fa"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/oranmcclintock/quotanap/releases/download/v0.5.0/quotanap-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8087bc2117b06870325eaae18a08586a267f48ef914822efe70cf42feb7fd261"
    end
    if Hardware::CPU.intel?
      url "https://github.com/oranmcclintock/quotanap/releases/download/v0.5.0/quotanap-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "4d4f822706eee0f47030fa820640fb55c3650114ed5ff7d154237da375fd7bf1"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-pc-windows-gnu":    {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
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
      bin.install "quotanap"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "quotanap"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "quotanap"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "quotanap"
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
