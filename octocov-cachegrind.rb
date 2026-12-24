class OctocovCachegrind < Formula
  desc 'Generate octocov custom metrics JSON from the output of `valgrind --tool=cachegrind`.'
  version '0.2.11'
  homepage 'https://github.com/k1LoW/octocov-cachegrind'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/k1LoW/octocov-cachegrind/releases/download/v0.2.11/octocov-cachegrind_v0.2.11_darwin_arm64.zip'
      sha256 '9898bad4e98246ae3c910857178e552c2e240d3958d20d3fef13dde670ac3d94'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/k1LoW/octocov-cachegrind/releases/download/v0.2.11/octocov-cachegrind_v0.2.11_darwin_amd64.zip'
      sha256 '51008611e333f862c5da8de09e9c5958f20715fceaf045f980b0f3332134f845'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/k1LoW/octocov-cachegrind/releases/download/v0.2.11/octocov-cachegrind_v0.2.11_linux_arm64.tar.gz'
      sha256 '1a79819c13a999b6a3ef74e59f046b12f16205ec526f200228d5cdfd4187afaa'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/k1LoW/octocov-cachegrind/releases/download/v0.2.11/octocov-cachegrind_v0.2.11_linux_amd64.tar.gz'
      sha256 '897f639eb25b45ec897caa20ad5bb9bb2fca3d39b035de6b2f096b7b3759233a'
    end
  end

  head do
    url 'https://github.com/k1LoW/octocov-cachegrind.git'
    depends_on 'go' => :build
  end

  def install
    if build.head?
      system 'make', 'build'
    end
    bin.install 'octocov-cachegrind'
  end
end
