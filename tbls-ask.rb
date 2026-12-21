class TblsAsk < Formula
  desc 'tbls-ask is an external subcommand of tbls for asking OpenAI using the datasource.'
  version '0.7.3'
  homepage 'https://github.com/k1LoW/tbls-ask'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/k1LoW/tbls-ask/releases/download/v0.7.3/tbls-ask_v0.7.3_darwin_arm64.zip'
      sha256 'afca420fdd2f15449fe24749377893d3620d13ad969856a7cab4247dbb80bed8'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/k1LoW/tbls-ask/releases/download/v0.7.3/tbls-ask_v0.7.3_darwin_amd64.zip'
      sha256 'e5672807d19216f562fe8d4784f38067259bca6c50ee4bc88e3135f672ec2d13'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/k1LoW/tbls-ask/releases/download/v0.7.3/tbls-ask_v0.7.3_linux_arm64.tar.gz'
      sha256 'b32ae8862d584b08c4054fb234ad48c184df01c525a0bf21d79753dcf9b8ad3d'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/k1LoW/tbls-ask/releases/download/v0.7.3/tbls-ask_v0.7.3_linux_amd64.tar.gz'
      sha256 '200513a15b31bcae104c445bd558afd2942440ba1a55fab0ae4dbb6eac2d4fda'
    end
  end

  head do
    url 'https://github.com/k1LoW/tbls-ask.git'
    depends_on 'go' => :build
  end

  def install
    if build.head?
      system 'make', 'build'
    end
    bin.install 'tbls-ask'
  end
end
