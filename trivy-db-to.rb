class TrivyDbTo < Formula
  desc 'trivy-db-to is a tool for migrating/converting vulnerability information from Trivy DB to other datasource.'
  version '2.2.13'
  homepage 'https://github.com/k1LoW/trivy-db-to'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/k1LoW/trivy-db-to/releases/download/v2.2.13/trivy-db-to_v2.2.13_darwin_arm64.zip'
      sha256 '251e1e18a8798ef879d8faa7f821dc0084532f6d695b059c845be26c3220aa65'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/k1LoW/trivy-db-to/releases/download/v2.2.13/trivy-db-to_v2.2.13_darwin_amd64.zip'
      sha256 'fce546b478979671fbfad83ac6e0668e96c54ccf0d933a27183194516e1589a8'
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url 'https://github.com/k1LoW/trivy-db-to/releases/download/v2.2.13/trivy-db-to_v2.2.13_linux_amd64.tar.gz'
      sha256 'a6b934c65cc20e1428394ad89598d54369409b1a6d1e50f40098817291c25ba6'
    end
  end

  head do
    url 'https://github.com/k1LoW/trivy-db-to.git'
    depends_on 'go' => :build
  end

  def install
    if build.head?
      system 'make', 'build'
    end
    bin.install 'trivy-db-to'
  end
end
