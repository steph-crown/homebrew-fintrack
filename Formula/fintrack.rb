class Fintrack < Formula
  desc "A local-first CLI financial tracker for managing income and expenses"
  homepage "https://github.com/steph-crown/fintrack/readme.md"
  version "0.3.6"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/steph-crown/fintrack/releases/download/v0.3.6/fintrack-aarch64-apple-darwin.tar.xz"
      sha256 "4886ec0dc5533d2b127033ca9f54c2aa9fe94f4e974e17af5880e37e3e94ee2e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/steph-crown/fintrack/releases/download/v0.3.6/fintrack-x86_64-apple-darwin.tar.xz"
      sha256 "d617067801dcff6511c6540a5180075cea8052a8494cc2a852c5f1827146c5ca"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/steph-crown/fintrack/releases/download/v0.3.6/fintrack-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d3b42fc3b1182466746613e7477bc0836473db016d841aef901c36121a69a86c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/steph-crown/fintrack/releases/download/v0.3.6/fintrack-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0674bc8e779ffbf9f6054fad43f6516d59a6c5193ae75f8d4319024fe6d113eb"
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
