class Quotanap < Formula
  desc "Quota-aware checkpoint-and-sleep supervisor for Antigravity CLI (agy)"
  homepage "https://github.com/oranmcclintock/quotanap"
  version "0.5.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/oranmcclintock/quotanap/releases/download/v0.5.1/quotanap-aarch64-apple-darwin.tar.xz"
      sha256 "f09d2090cabbbdb01c414a31554d9e1e73d6cce60e9504a8738fd76dc5f77e86"
    end
    if Hardware::CPU.intel?
      url "https://github.com/oranmcclintock/quotanap/releases/download/v0.5.1/quotanap-x86_64-apple-darwin.tar.xz"
      sha256 "6c7f0aaa81c044c43e852dd34f8429431f68d044a840cb69d2aac24ebcc7536c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/oranmcclintock/quotanap/releases/download/v0.5.1/quotanap-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8dcf2bb82c33162074c8f0d10f8b5151d4f20c5c6a0dbeb0a1b7624bb6a77665"
    end
    if Hardware::CPU.intel?
      url "https://github.com/oranmcclintock/quotanap/releases/download/v0.5.1/quotanap-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e7b7288d1f8af227b4f2a2a3340fe80b7b0268da56a09978cd7c46526c4a3df9"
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
