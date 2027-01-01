class TalosSdk < Formula
  include Language::Python::Virtualenv

  desc "Talos Protocol SDK CLI and Conformance Test Suite"
  homepage "https://talosprotocol.com"
  url "https://github.com/talosprotocol/talos-sdk-py/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "6336bbc93a4dd61126f2c5b1f5ee7193c0304234529f49cacff0d0c8c5edadde"
  license "Apache-2.0"

  depends_on "python@3.12"

  def install
    virtualenv_create(libexec, "python3.12")
    system libexec/"bin/pip", "install", "git+https://github.com/talosprotocol/talos-contracts.git@c5f90430da9e2356a1a3d0c78031ff0e885d1cbd#subdirectory=python"
    system libexec/"bin/pip", "install", "-v", buildpath
    bin.install_symlink libexec/"bin/talos-sdk"
  end

  test do
    assert_match "usage: talos-sdk", shell_output("#{bin}/talos-sdk --help")
    py_check = "import importlib.metadata; print(importlib.metadata.version('talos-contracts'))"
    output = shell_output("#{libexec}/bin/python -c \"#{py_check}\"")
    assert_equal "1.2.0", output.strip
  end
end
