class Talos < Formula
  include Language::Python::Virtualenv

  desc "Decentralized, secure communication protocol & CLI for AI agents"
  homepage "https://talosprotocol.com"
  url "https://github.com/talosprotocol/talos/archive/refs/tags/v5.15.9.tar.gz"
  sha256 "75f46e65d253c1c41b267a5cb4844f1a89ceffd726a787f10b7889c162149019"
  license "Apache-2.0"

  depends_on "python@3.12"

  def install
    virtualenv_create(libexec, "python3.12")
    system libexec/"bin/pip", "install", "-v", buildpath
    bin.install_symlink Dir[libexec/"bin/talos*"]
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/talos --help")
    assert_match "Usage:", shell_output("#{bin}/talos-server --help")
  end
end
