class TalosUcp < Formula
  include Language::Python::Virtualenv

  desc "Universal Commerce Protocol (UCP) MCP Connector for Talos"
  homepage "https://talosprotocol.com"
  url "https://github.com/talosprotocol/talos-ucp-connector/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "f035839c356dc93afef9e157548b083481712709cd223deffba863c65a4276cf"
  license "Apache-2.0"

  depends_on "python@3.12"

  def install
    virtualenv_create(libexec, "python3.12")
    system libexec/"bin/pip", "install", "git+https://github.com/talosprotocol/talos-contracts.git#subdirectory=python"
    system libexec/"bin/pip", "install", "mcp<2"
    system libexec/"bin/pip", "install", "-v", buildpath
    bin.install_symlink libexec/"bin/talos-ucp"
  end

  test do
    assert_path_exists bin/"talos-ucp"
    py_check = "import talos_ucp_connector; print(talos_ucp_connector.__name__)"
    output = shell_output("#{libexec}/bin/python -c \"#{py_check}\"")
    assert_equal "talos_ucp_connector", output.strip
  end
end
