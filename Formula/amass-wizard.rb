class AmassWizard < Formula
  desc "Interactive install, credential import, and live-validation wizard for OWASP Amass v5"
  homepage "https://github.com/legitbizXYZ/amass-wizard"
  url "https://github.com/legitbizXYZ/amass-wizard/archive/bb898b53ef4a7d1a023152205e8713b1e07a45bd.tar.gz"
  version "0.1.0"
  sha256 "6640af2e89ea720c9477f53c6c00742828e8a35e99cb65b34327fb64e8190f7f"
  license "MIT"
  head "https://github.com/legitbizXYZ/amass-wizard.git", branch: "main"

  depends_on "amass"
  depends_on "jq"
  depends_on "yq"

  def install
    bin.install "amass_wizard.sh" => "amass-wizard"
  end

  test do
    assert_match "amass", shell_output("#{bin}/amass-wizard --help")
  end
end
