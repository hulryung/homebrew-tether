class SerialTether < Formula
  desc "Daemon and CLI that lets AI agents and humans share a single serial device. Ships `tetherd` (daemon) and `tether` (non-interactive client) with JSON-RPC over NDJSON, UDS and TCP transports, and agent-friendly defaults."
  homepage "https://github.com/hulryung/serial-tether"
  version "0.13.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/hulryung/serial-tether/releases/download/v0.13.0/serial-tether-aarch64-apple-darwin.tar.xz"
      sha256 "5ddbe29f9d34780bd9fa26c35e452e8d2c10a1fd6892e21f2b99df9d009f0ad8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hulryung/serial-tether/releases/download/v0.13.0/serial-tether-x86_64-apple-darwin.tar.xz"
      sha256 "e23951d7e1c2a4bb058f726dcae6b91348498b92d2e7b768694ede3bab196b59"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/hulryung/serial-tether/releases/download/v0.13.0/serial-tether-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "1532ec3b843c769a3945be5af076bfd5df4df04dc3cdb263831a35a600951034"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hulryung/serial-tether/releases/download/v0.13.0/serial-tether-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "3f41d7c5e35ce6cf454d82a887f4171f7cd9f2cd5004f1c3d092aecfea965fff"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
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
      bin.install "tether", "tetherd"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "tether", "tetherd"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "tether", "tetherd"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "tether", "tetherd"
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
