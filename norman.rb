# typed: false
# frozen_string_literal: true

class Norman < Formula
  desc "Personal local butler for software errands, driven by a git ledger"
  homepage "https://github.com/k1LoW/norman"
  version "0.7.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/k1LoW/norman/releases/download/v0.7.0/norman_v0.7.0_darwin_arm64.zip"
      sha256 "c8ebf7695a3383920313e7c0be0f0b132424334d7faef600ef163b1341b3f122"
    end
    if Hardware::CPU.intel?
      url "https://github.com/k1LoW/norman/releases/download/v0.7.0/norman_v0.7.0_darwin_amd64.zip"
      sha256 "093bfda02d78649596f5282499176799961f9fba8bf944b213080932c6979977"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/k1LoW/norman/releases/download/v0.7.0/norman_v0.7.0_linux_arm64.tar.gz"
      sha256 "446a8beb02a66c16ff5ad4e6517c07fd9b27043f0104f8a4a5b1da11141625d2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/k1LoW/norman/releases/download/v0.7.0/norman_v0.7.0_linux_amd64.tar.gz"
      sha256 "f181a37aed5916f1d0feb63f9d1444e8639cc6bedc29d33309226d4e51cb4bb2"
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
