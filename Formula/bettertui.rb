class Bettertui < Formula
  desc "Friendlier TUI and web dashboard for bettercap over its REST/WebSocket API"
  homepage "https://github.com/legitbizXYZ/bettertui"
  url "https://github.com/legitbizXYZ/bettertui/archive/e16c0361842cf7536bf1dbe5060c56b517e8ea94.tar.gz"
  version "0.1.0"
  sha256 "528a38163a47d026bf2e9830ba06562034a8ac2e06c9d14d7234a22d7bc7947a"
  license "MIT"
  head "https://github.com/legitbizXYZ/bettertui.git", branch: "main"

  depends_on "uv" => :build
  depends_on "bettercap"
  depends_on "python@3.12"

  def install
    python = Formula["python@3.12"].opt_bin/"python3.12"
    system "uv", "venv", "--clear", "--python", python, libexec
    system "uv", "pip", "install", "--python", libexec/"bin/python", "#{buildpath}[stream]"
    bin.install_symlink libexec/"bin/bettertui"
    bin.install_symlink libexec/"bin/bettertui-web"
  end

  test do
    assert_match "bettertui", shell_output("#{bin}/bettertui --help")
  end
end
