class OctocovGoTestBench < Formula
  desc 'Generate custom metrics JSON from the output of `go test -bench`.'
  version '1.7.12'
  homepage 'https://github.com/k1LoW/octocov-go-test-bench'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/k1LoW/octocov-go-test-bench/releases/download/v1.7.12/octocov-go-test-bench_v1.7.12_darwin_arm64.zip'
      sha256 'cf25f0fa947217c3948847bd189607b00390a7ba8a0a42ee29f49ca2074c94a9'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/k1LoW/octocov-go-test-bench/releases/download/v1.7.12/octocov-go-test-bench_v1.7.12_darwin_amd64.zip'
      sha256 '5a25dd11134a5d27d407b874668740a3417f6a1fd58ba877d088cabbcc755e25'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/k1LoW/octocov-go-test-bench/releases/download/v1.7.12/octocov-go-test-bench_v1.7.12_linux_arm64.tar.gz'
      sha256 '935d6470831f987109472dc1bd57feeecd21615fe8401061c02872afe60e37d1'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/k1LoW/octocov-go-test-bench/releases/download/v1.7.12/octocov-go-test-bench_v1.7.12_linux_amd64.tar.gz'
      sha256 'c4923fefba953e42bd86f35f929e3efa64cd98541872de8da2c05bd6572d2693'
    end
  end

  head do
    url 'https://github.com/k1LoW/octocov-go-test-bench.git'
    depends_on 'go' => :build
  end

  def install
    if build.head?
      system 'make', 'build'
    end
    bin.install 'octocov-go-test-bench'
  end
end
