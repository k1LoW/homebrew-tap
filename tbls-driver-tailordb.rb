class TblsDriverTailordb < Formula
  desc 'tbls driver for TailorDB schema definition'
  version '0.3.3'
  homepage 'https://github.com/k1LoW/tbls-driver-tailordb'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/k1LoW/tbls-driver-tailordb/releases/download/v0.3.3/tbls-driver-tailordb_v0.3.3_darwin_arm64.zip'
      sha256 '7e5a0dc0355456d5c408c67d60f25aaaa70866b8dfec23eabad85aa3ed4cfa29'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/k1LoW/tbls-driver-tailordb/releases/download/v0.3.3/tbls-driver-tailordb_v0.3.3_darwin_amd64.zip'
      sha256 '4c1146bd057ded8365a9e4ec8b456f6c75899b25bd6e5e8c1dcc56040ae2baf0'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/k1LoW/tbls-driver-tailordb/releases/download/v0.3.3/tbls-driver-tailordb_v0.3.3_linux_arm64.tar.gz'
      sha256 '79bdf74fff87350cffd872a83687e216ca3dc39984cc526e0f4598bc073fd4c7'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/k1LoW/tbls-driver-tailordb/releases/download/v0.3.3/tbls-driver-tailordb_v0.3.3_linux_amd64.tar.gz'
      sha256 'dd4249c422ebde1da0718f122fd8b69d98972474410512c3d0d5d7375ca7b496'
    end
  end

  head do
    url 'https://github.com/k1LoW/tbls-driver-tailordb.git'
    depends_on 'go' => :build
  end

  def install
    if build.head?
      system 'make', 'build'
    end
    bin.install 'tbls-driver-tailordb'
  end
end
