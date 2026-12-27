class Syslog2cef < Formula
  include Language::Python::Virtualenv

  desc "Convert syslog to ArcSight Common Event Format (CEF)"
  homepage "https://github.com/allamiro/syslog2cef"
  url "https://files.pythonhosted.org/packages/12/54/45b90cc6a0acef4881f9f43299ce2dfdc25559f1fc10dae3f37527236168/syslog2cef-0.12.0.tar.gz"
  sha256 "5e2e8fcebe43a588c2b5ba15034f6d981a9526137ad8129733be206332851934"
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
