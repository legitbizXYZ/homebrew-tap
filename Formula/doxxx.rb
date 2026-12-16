class Doxxx < Formula
  desc "OSINT CLI and MCP server for username, email and phone recon"
  homepage "https://github.com/legitbizXYZ/doxxx"
  url "https://files.pythonhosted.org/packages/f5/6e/b3575d111227b38b8dcef7c417b9b5c91e34c244f03a7bebbfa51bba9cbf/doxxx-1.7.0.2.tar.gz"
  sha256 "4a455a6917a94fddd0b5e959bf1b8aaf8d19daf7d4767db12ba449f66475c155"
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
