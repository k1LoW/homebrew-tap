class Tbls < Formula
  desc 'tbls is a CI-Friendly tool for document a database, written in Go.'
  version '1.98.0'
  homepage 'https://github.com/k1LoW/tbls'

  deprecate! date: "2025-08-02", because: "please use the official Homebrew formula instead"

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/k1LoW/tbls/releases/download/v1.98.0/tbls_v1.98.0_darwin_arm64.zip'
      sha256 'ccf86e3edbf4394fb2d357740777d55f228d0dd18a44b109298143932aa73159'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/k1LoW/tbls/releases/download/v1.98.0/tbls_v1.98.0_darwin_amd64.zip'
      sha256 '91782818e21874130f76d73dd583c399d5bdda8b91529408d1630fe4b9bfecf8'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/k1LoW/tbls/releases/download/v1.98.0/tbls_v1.98.0_linux_arm64.tar.gz'
      sha256 '2ffbba333c594bb96d71859d7a1b20b550ffed99236f17690a949e79e745f241'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/k1LoW/tbls/releases/download/v1.98.0/tbls_v1.98.0_linux_amd64.tar.gz'
      sha256 '964c1109cb7eb6ba301bc97a04a6465df704b393e44a9bff2c0ba173dffd5a67'
    end
  end

  head do
    url 'https://github.com/k1LoW/tbls.git'
    depends_on 'go' => :build
  end

  def install
    if build.head?
      system 'make', 'build'
    end
    system './tbls', 'completion', 'bash', '--out', 'tbls.bash'
    system './tbls', 'completion', 'zsh', '--out', 'tbls.zsh'
    bin.install 'tbls'
    bash_completion.install 'tbls.bash' => 'tbls'
    zsh_completion.install 'tbls.zsh' => '_tbls'
  end
end
