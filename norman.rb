# typed: false
# frozen_string_literal: true

class Norman < Formula
  desc "Personal local butler for software errands, driven by a git ledger"
  homepage "https://github.com/k1LoW/norman"
  version "0.6.1"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/k1LoW/norman/releases/download/v0.6.1/norman_v0.6.1_darwin_arm64.zip"
      sha256 "f500ae2ab0a2d74e8dbf8dce76af3fbc2aed9e1b685da3ebdb3b8d90d3a32e29"
    end
    if Hardware::CPU.intel?
      url "https://github.com/k1LoW/norman/releases/download/v0.6.1/norman_v0.6.1_darwin_amd64.zip"
      sha256 "fade5a23acc3088291d6aed14a2f9e10331b04ec670a428e8837e43739c0e8d3"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/k1LoW/norman/releases/download/v0.6.1/norman_v0.6.1_linux_arm64.tar.gz"
      sha256 "366b2a9bf0119a5613e9706a94b1882babdb4e34be235ff6f0d930fc9442a04b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/k1LoW/norman/releases/download/v0.6.1/norman_v0.6.1_linux_amd64.tar.gz"
      sha256 "d7b8ef27438d74dc40ef2690ddc3b171feae949ac080fb9c791e4d59744b1d2c"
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
