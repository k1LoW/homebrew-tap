class Runn < Formula
  desc 'runn is a tool for running operations following a scenario.'
  homepage 'https://github.com/k1LoW/runn'
  version '1.12.0'
  license 'MIT'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/k1LoW/runn/releases/download/v1.12.0/runn_v1.12.0_darwin_arm64.zip'
      sha256 'ad17d221ca24a47d3bc07a1dec552dab19c8da07a466633cbe292756bed15b43'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/k1LoW/runn/releases/download/v1.12.0/runn_v1.12.0_darwin_amd64.zip'
      sha256 '81055331a4b5db99f98ab81fd709d77e956869cffc866cb25a5bc90b65720754'
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url 'https://github.com/k1LoW/runn/releases/download/v1.12.0/runn_v1.12.0_linux_amd64.tar.gz'
      sha256 '953eb87d78d149ae89233842f5e16d7430781db784f763c48890ecef6f331f22'
    end
  end

  head do
    url 'https://github.com/k1LoW/runn.git'
    depends_on 'go' => :build
  end

  def install
    system 'make', 'build' if build.head?
    bin.install 'runn'
    output = Utils.safe_popen_read("#{bin}/runn", 'completion', 'bash')
    (bash_completion/'runn').write output
    output = Utils.safe_popen_read("#{bin}/runn", 'completion', 'zsh')
    (zsh_completion/'_runn').write output
  end
end
