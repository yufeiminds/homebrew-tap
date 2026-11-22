class Nameary < Formula
  desc "Find a name before you commit"
  homepage "https://github.com/yufeiminds/nameary"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/yufeiminds/nameary/releases/download/v0.2.0/nameary_0.2.0_darwin_arm64.tar.gz"
      sha256 "d35166f619a23eb05c9e38807f283fda7ec1d0f6213a68775ed5bbfeb94ecb6e"
    end

    on_intel do
      url "https://github.com/yufeiminds/nameary/releases/download/v0.2.0/nameary_0.2.0_darwin_amd64.tar.gz"
      sha256 "2205918e847ea1e7a5f6e56aa68da3e2df1287d0520447c90170105832c86bb9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yufeiminds/nameary/releases/download/v0.2.0/nameary_0.2.0_linux_arm64.tar.gz"
      sha256 "7ba720d1696a3a5cc88b11aef9287bfc18806305d610849bb05cddd2a8f95f91"
    end

    on_intel do
      url "https://github.com/yufeiminds/nameary/releases/download/v0.2.0/nameary_0.2.0_linux_amd64.tar.gz"
      sha256 "7858d39931063f8406883b45ea91040861c80fa9e131b195670dce72c644b99d"
    end
  end

  def install
    bin.install "nameary"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nameary version")
  end
end
