class Lpc < Formula
  include Language::Python::Virtualenv

  desc "Open any folder in a local AI workspace: code, Creative Studio, GPUs, deploys"
  homepage "https://logicpacks.io"
  url "https://files.pythonhosted.org/packages/17/59/8a58c1cf0ea7200238a3e496ba8038e35c495d8f87dd8ffdad7da397bd71/logicpacks-1.1.2.tar.gz"
  sha256 "032770600f431092346cd28471e23cffc112ee9fbcce8a5006660b3ba7a3981d"
  license "Apache-2.0"

  depends_on "cryptography"
  depends_on "python@3.14"

  resource "setuptools" do
    url "https://files.pythonhosted.org/packages/70/b3/c19426f783614d625699a4b247faf628ea9ab1db228674491767b417f9e1/setuptools-84.2.1.tar.gz"
    sha256 "3ff8b3b5492a0aa66960f4419365a86b84e013070d4313e4d4a6894f5d64d6bc"
  end

  def install
    virtualenv_install_with_resources
  end

  def caveats
    <<~EOS
      lpc downloads its native parts (the workspace server and Creative Studio) on first run,
      each checked against its SHA-256, into ~/.logicpacks/bin. To get them now: lpc update
      Next: cd into your project and run: lpc .
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lpc --version")
    assert_match version.to_s, shell_output("#{bin}/logicpacks --version")
  end
end
