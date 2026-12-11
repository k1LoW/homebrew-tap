# typed: false
# frozen_string_literal: true

class Norman < Formula
  desc "Personal local butler for software errands, driven by a git ledger"
  homepage "https://github.com/k1LoW/norman"
  version "0.4.1"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/k1LoW/norman/releases/download/v0.4.1/norman_v0.4.1_darwin_arm64.zip"
      sha256 "804c606fe06cba5c88185faafba12da5fdc54b70db0261ef8fa05a6e234c5a1d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/k1LoW/norman/releases/download/v0.4.1/norman_v0.4.1_darwin_amd64.zip"
      sha256 "3dea0c6c926253d64bfd381244749fbefcdbb5e3030199d23028a9d6da6f38f5"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/k1LoW/norman/releases/download/v0.4.1/norman_v0.4.1_linux_arm64.tar.gz"
      sha256 "5766dbae2fe931d15d7a3370f5a21ff0f31e2bae953cffefed3a40d330e1b899"
    end
    if Hardware::CPU.intel?
      url "https://github.com/k1LoW/norman/releases/download/v0.4.1/norman_v0.4.1_linux_amd64.tar.gz"
      sha256 "581fc664cba8a733e089c3cbdf09283c4bdbab9014c79a29e684c6badd75f021"
    end
  end

  head do
    url "https://github.com/k1LoW/norman.git"
    depends_on "go" => :build
  end

  def install
    system "make", "build" if build.head?
    bin.install "norman"
    generate_completions_from_executable(bin/"norman", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/norman --version")
  end
end
