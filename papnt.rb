class Papnt < Formula
  include Language::Python::Virtualenv

  desc "Academic paper management with Notion"
  homepage "https://github.com/issakuss/papnt"
  url "https://github.com/issakuss/papnt/releases/download/0.4.1/papnt-0.4.1.tar.gz"
  sha256 "d808d05f9fa1802f116f47a17c5e322315e4e5845390049e3ee238de85a4bcc2"
  
  license "Apache-2.0"

  depends_on "python@3.11"

  def install
    venv = virtualenv_create(libexec, "python3.11")
    system libexec/"bin/python", "-m", "pip", "install", "--upgrade", "pip", "setuptools", "wheel"
    system libexec/"bin/python", "-m", "pip", "install", ".", "--use-pep517"
    bin.install_symlink libexec/"bin/papnt"
  end

  test do
    system "#{bin}/papnt", "--help"
  end
end