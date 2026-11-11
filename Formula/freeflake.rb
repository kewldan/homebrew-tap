class Freeflake < Formula
  desc "Free, open-source snow for your desktop, with an advent Christmas tree"
  homepage "https://github.com/kewldan/freeflake"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kewldan/freeflake/releases/download/v1.0.0/freeflake-1.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "7c918edf82a487ab50e9d6f1b3c0d09659657d9227967b4aeb50c1a70a51fff7"
    end
    on_intel do
      url "https://github.com/kewldan/freeflake/releases/download/v1.0.0/freeflake-1.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "ec6cd96199b4e1350b98fe0b2a901af07895abddbe112aea7b7ff3e34a60b9f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kewldan/freeflake/releases/download/v1.0.0/freeflake-1.0.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e1861cb0dc9abb931274efa9c8775cfd6bac00ef43de92c90c7b305b8e1a0650"
    end
    on_intel do
      url "https://github.com/kewldan/freeflake/releases/download/v1.0.0/freeflake-1.0.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1a3aac9b13314484718bcf0078211d1722d83957819c7cba8842dc04346072b9"
    end
  end

  def install
    bin.install "freeflake"
  end

  service do
    run opt_bin/"freeflake"
    keep_alive false
  end

  test do
    assert_predicate bin/"freeflake", :executable?
  end
end
