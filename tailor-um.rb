class TailorUm < Formula
  version '0.4.1'
  homepage 'https://github.com/k1LoW/tailor-um'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/k1LoW/tailor-um/releases/download/v0.4.1/tailor-um_v0.4.1_darwin_arm64.zip'
      sha256 '153471adc41686a48efd1f5f0f3f09c6a1d3fa7d7ee6c866904e127b9bd76d2a'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/k1LoW/tailor-um/releases/download/v0.4.1/tailor-um_v0.4.1_darwin_amd64.zip'
      sha256 '5190aab0cadb53fe6ec877ece5e804113cc1aa9b3ef6f4f33a9e3c899c409310'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/k1LoW/tailor-um/releases/download/v0.4.1/tailor-um_v0.4.1_linux_arm64.tar.gz'
      sha256 '30183de1c58454055520e1af95568afb85be48fee84d6deff602b7f3653b9071'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/k1LoW/tailor-um/releases/download/v0.4.1/tailor-um_v0.4.1_linux_amd64.tar.gz'
      sha256 '6f088cc4f84548dd0eca24eedc9d8d93eed6ae4b5843dd4e99614d1832951a8f'
    end
  end

  head do
    url 'https://github.com/k1LoW/tailor-um.git'
    depends_on 'go' => :build
  end

  def install
    if build.head?
      system 'make', 'build'
    end
    bin.install 'tailor-um'
  end
end
