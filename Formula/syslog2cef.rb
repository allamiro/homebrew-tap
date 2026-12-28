class Syslog2cef < Formula
  include Language::Python::Virtualenv

  desc "Convert syslog to ArcSight Common Event Format (CEF)"
  homepage "https://github.com/allamiro/syslog2cef"
  url "https://files.pythonhosted.org/packages/87/f8/ad095d765a97a3395d0bec0650f8c39540bbfb2e0adff7d92e8aedb7d65d/syslog2cef-0.13.0.tar.gz"
  sha256 "8557cf5a168f4119f7ccf04dfa4925527dc4146623908a7930d1104440217f73"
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
