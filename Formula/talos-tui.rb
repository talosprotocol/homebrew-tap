class TalosTui < Formula
  include Language::Python::Virtualenv

  desc "Terminal User Interface (TUI) for Talos Protocol monitoring and control"
  homepage "https://talosprotocol.com"
  url "https://github.com/talosprotocol/talos-tui/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "bc8c391c72991ef972d42972d8d6140a0a9aacbb8c0603b0fec0eeb2d47593c0"
  license "Apache-2.0"

  depends_on "python@3.12"

  def install
    virtualenv_create(libexec, "python3.12")
    system libexec/"bin/pip", "install", "-v", buildpath/"python"
    bin.install_symlink libexec/"bin/talos-tui"
  end

  test do
    assert_path_exists bin/"talos-tui"
    output = shell_output("#{bin}/talos-tui 2>&1", 1)
    assert_match "TALOS_TUI_ADMIN_SECRET", output
  end
end
