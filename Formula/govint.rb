class Govint < Formula
  desc "Public-records OSINT: pivot across SEC, sanctions, contracts, FEC, LEI, and FAA data"
  homepage "https://github.com/legitbizXYZ/govint"
  url "https://github.com/legitbizXYZ/govint/archive/40037c202496c7b3397c234bb9356b8b2b6f96ac.tar.gz"
  version "0.1.0"
  sha256 "e75af76bcf3285f70dd9d3d926d46ee67b643519b35cd643bfc94fe7dafe2675"
  license "MIT"
  head "https://github.com/legitbizXYZ/govint.git", branch: "main"

  depends_on "uv" => :build
  depends_on "python@3.12"

  def install
    python = Formula["python@3.12"].opt_bin/"python3.12"
    system "uv", "venv", "--clear", "--python", python, libexec
    system "uv", "pip", "install", "--python", libexec/"bin/python", buildpath
    bin.install_symlink libexec/"bin/govint"
  end

  test do
    assert_match "govint", shell_output("#{bin}/govint --help")
  end
end
