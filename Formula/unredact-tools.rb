class UnredactTools < Formula
  desc "See what metadata and hidden content your files leak, then scrub them locally"
  homepage "https://unredact.tools"
  url "https://files.pythonhosted.org/packages/27/2c/a0cfad19f497e24a5a5d80147d66d883077a6c429068e5ee2a138e29f9f3/unredact_tools-0.2.1.tar.gz"
  sha256 "65b8c38c94a23425fd3ca9b34d4d39b9847ee04e9143a80421a2bee2ceddfe19"
  license "MIT"
  head "https://github.com/legitbizXYZ/unredact.tools.git", branch: "main"

  depends_on "uv" => :build
  depends_on "ffmpeg"
  depends_on "python@3.12"
  depends_on "tesseract"

  def install
    python = Formula["python@3.12"].opt_bin/"python3.12"
    system "uv", "venv", "--clear", "--python", python, libexec
    system "uv", "pip", "install", "--python", libexec/"bin/python", buildpath
    bin.install_symlink libexec/"bin/unredact.tools"
    bin.install_symlink libexec/"bin/unredact"
    bin.install_symlink libexec/"bin/unredact-file"
  end

  test do
    assert_match "unredact", shell_output("#{bin}/unredact --help")
  end
end
