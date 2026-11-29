class Doxxx < Formula
  desc "OSINT CLI and MCP server for email and username intelligence across 2,720+ scan vectors"
  homepage "https://github.com/legitbizXYZ/doxxx"
  url "https://files.pythonhosted.org/packages/d3/33/2fb2f711ad15d3b60af55eef4deeba20078b6089e9ac987d38c968120329/doxxx-1.5.2.5.tar.gz"
  sha256 "9db29fa37c2e22bbd10c7eb5c1bbddcd6ae80c535e188051fe68cac7957edb66"
  license "MIT"
  head "https://github.com/legitbizXYZ/doxxx.git", branch: "main"

  depends_on "uv" => :build
  depends_on "python@3.12"

  def install
    python = Formula["python@3.12"].opt_bin/"python3.12"
    system "uv", "venv", "--clear", "--python", python, libexec
    system "uv", "pip", "install", "--python", libexec/"bin/python", buildpath
    bin.install_symlink libexec/"bin/doxxx"
    bin.install_symlink libexec/"bin/doxxx-mcp"
    bin.install_symlink libexec/"bin/doxxx-track"
  end

  test do
    assert_match "doxxx", shell_output("#{bin}/doxxx --help")
  end
end
