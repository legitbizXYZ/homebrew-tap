class Lockbox < Formula
  desc "Encrypt folders into age vaults, shred originals, share zero-knowledge links"
  homepage "https://github.com/legitbizXYZ/lockbox"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/legitbizXYZ/lockbox/releases/download/v1.0.0/lockbox_1.0.0_darwin_arm64.tar.gz"
      sha256 "e1db3b867b87fae9d63ea2b2138e7ef8503404c5cc1236d3fa132d74e60beee8"
    end
    on_intel do
      url "https://github.com/legitbizXYZ/lockbox/releases/download/v1.0.0/lockbox_1.0.0_darwin_amd64.tar.gz"
      sha256 "5c1eeacc0b2cc5db559808c13c13caebf132afb8541f67fcb6a643661191cda3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/legitbizXYZ/lockbox/releases/download/v1.0.0/lockbox_1.0.0_linux_arm64.tar.gz"
      sha256 "1b7a464620ac16a03c39db796291422d5cc2f9f0ca222160d2a067a10ccda8c5"
    end
    on_intel do
      url "https://github.com/legitbizXYZ/lockbox/releases/download/v1.0.0/lockbox_1.0.0_linux_amd64.tar.gz"
      sha256 "189401f26587e77a5e6432be3673f4426f40193faa4e145c7e705ebfb96bfe54"
    end
  end

  def install
    bin.install "lockbox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lockbox version")
  end
end
