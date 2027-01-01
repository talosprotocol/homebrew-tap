class TalosGateway < Formula
  include Language::Python::Virtualenv

  desc "Unified LLM Inference and MCP Tool Gateway for Talos Protocol"
  homepage "https://talosprotocol.com"
  url "https://github.com/talosprotocol/talos-ai-gateway/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "e45b7205798b73bd09a89b56e80d033d8140f5f07e3bce5670b34591a5e955a7"
  license "Apache-2.0"

  depends_on "python@3.12"

  def install
    virtualenv_create(libexec, "python3.12")
    system libexec/"bin/pip", "install", "git+https://github.com/talosprotocol/talos-contracts.git@c5f90430da9e2356a1a3d0c78031ff0e885d1cbd#subdirectory=python"
    system libexec/"bin/pip", "install", "-v", buildpath
    bin.install_symlink libexec/"bin/talos-gateway"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/talos-gateway --help")
    py_check = "import importlib.metadata; print(importlib.metadata.version('talos-contracts'))"
    output = shell_output("#{libexec}/bin/python -c \"#{py_check}\"")
    assert_equal "1.2.0", output.strip
  end
end
