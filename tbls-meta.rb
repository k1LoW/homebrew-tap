class TblsMeta < Formula
  desc 'tbls-meta is an external subcommand of tbls for applying metadata managed by tbls to the datasource.'
  version '0.4.14'
  homepage 'https://github.com/k1LoW/tbls-meta'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/k1LoW/tbls-meta/releases/download/v0.4.14/tbls-meta_v0.4.14_darwin_arm64.zip'
      sha256 '5d1900e16475c85547972c92b43ca70a7cdb680169c9add1dd92514123db0c66'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/k1LoW/tbls-meta/releases/download/v0.4.14/tbls-meta_v0.4.14_darwin_amd64.zip'
      sha256 '5325128d318d48aaf978dbd4ba27ec4fe47b7a0874359b3225b9558b5a279b80'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/k1LoW/tbls-meta/releases/download/v0.4.14/tbls-meta_v0.4.14_linux_arm64.tar.gz'
      sha256 '6af54d354b39389568239c470e1e1fca71f076795d991a86da0f7ae28a290df9'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/k1LoW/tbls-meta/releases/download/v0.4.14/tbls-meta_v0.4.14_linux_amd64.tar.gz'
      sha256 '4283b7a6cf5ca72e42f680e6f21ac57e35e15f86e23aa8e384b414e1909b8667'
    end
  end

  head do
    url 'https://github.com/k1LoW/tbls-meta.git'
    depends_on 'go' => :build
  end

  def install
    if build.head?
      system 'make', 'build'
    end
    bin.install 'tbls-meta'
    generate_completions_from_executable(bin/'tbls-meta', 'completion')
  end
end
