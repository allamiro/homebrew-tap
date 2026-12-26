class Syslog2cef < Formula
  include Language::Python::Virtualenv

  desc "Convert syslog to ArcSight Common Event Format (CEF)"
  homepage "https://github.com/allamiro/syslog2cef"
  url "https://files.pythonhosted.org/packages/92/d5/f7455bf348a8d4c5351cd6279cfe6203f9290370282dd47c9c6b63d873f5/syslog2cef-0.11.0.tar.gz"
  sha256 "2e105d9b56c8648b4e804906bf181ec736ce0cd6d2e7997d89f36c637afd4b8a"
  license "MIT"

  depends_on "python@3.14"

  def install
    virtualenv_install_with_resources
  end

  test do
    line = "<38>Dec 24 10:11:14 web1 sshd[2214]: Failed password for root from 203.0.113.9 port 52144 ssh2"
    assert_match " act=denied src=203.0.113.9 ", pipe_output("#{bin}/syslogcef --strict", line)
    assert_match version.to_s, shell_output("#{bin}/syslogcef --version")
  end
end
