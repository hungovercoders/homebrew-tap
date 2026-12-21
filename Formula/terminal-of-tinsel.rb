class TerminalOfTinsel < Formula
  desc "Channel 25's Midwinter Special: the creatures of Christmas folklore, live in your terminal"
  homepage "https://github.com/hungovercoders/terminal-of-tinsel"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/hungovercoders/terminal-of-tinsel/releases/download/v0.2.0/terminal-of-tinsel-aarch64-apple-darwin.tar.xz"
      sha256 "b06814d2f891ae2d33f358994ab77e50dcd6fac14a3241949b4a667cc603480f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hungovercoders/terminal-of-tinsel/releases/download/v0.2.0/terminal-of-tinsel-x86_64-apple-darwin.tar.xz"
      sha256 "ca97d9d14510fb0eaefa4761cf670ff8cdbe9b4c70234a35a05c40815a339ef6"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/hungovercoders/terminal-of-tinsel/releases/download/v0.2.0/terminal-of-tinsel-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "50551885f7e275107de5c4ce8fc8082e35aef443e976481c748dd66f26bfc8a7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hungovercoders/terminal-of-tinsel/releases/download/v0.2.0/terminal-of-tinsel-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b20f8a9044231c02155ec49a494a1adb75b3b3fa2f2becc93b870fa3bbeff163"
    end
  end
  license "CC0-1.0"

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
      bin.install "terminal-of-tinsel"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "terminal-of-tinsel"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "terminal-of-tinsel"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "terminal-of-tinsel"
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
