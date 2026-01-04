class Fintrack < Formula
  desc "A local-first CLI financial tracker for managing income and expenses"
  homepage "https://github.com/steph-crown/fintrack/readme.md"
  version "0.3.5"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/steph-crown/fintrack/releases/download/v0.3.5/fintrack-aarch64-apple-darwin.tar.xz"
      sha256 "ecde4b6b713881c66a520932721171d9eb92393e7b6923bc005fca4cdea04e17"
    end
    if Hardware::CPU.intel?
      url "https://github.com/steph-crown/fintrack/releases/download/v0.3.5/fintrack-x86_64-apple-darwin.tar.xz"
      sha256 "733c341b5d50e7f9ec77971391050a128f8b422013eb6d93b04b798997c83907"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/steph-crown/fintrack/releases/download/v0.3.5/fintrack-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c19c112b93897d094fdc5093b1394465b2d4c429c7d0d3b43d7747436b755be4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/steph-crown/fintrack/releases/download/v0.3.5/fintrack-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8b88d38e3b2bfd06c5e4cfaa68757bed9970f320032de0087475f0e2f90507f6"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":              {},
    "aarch64-unknown-linux-gnu":         {},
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
    bin.install "fintrack" if OS.mac? && Hardware::CPU.arm?
    bin.install "fintrack" if OS.mac? && Hardware::CPU.intel?
    bin.install "fintrack" if OS.linux? && Hardware::CPU.arm?
    bin.install "fintrack" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
