# typed: false
# frozen_string_literal: true

class Norman < Formula
  desc "Personal local butler for software errands, driven by a git ledger"
  homepage "https://github.com/k1LoW/norman"
  version "0.8.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/k1LoW/norman/releases/download/v0.8.0/norman_v0.8.0_darwin_arm64.zip"
      sha256 "02d4399eb42e9d6f33cea2ee3d8e6ac7c9c107dc4cd8ff92f2cbc2ea72fd60d4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/k1LoW/norman/releases/download/v0.8.0/norman_v0.8.0_darwin_amd64.zip"
      sha256 "aec45b36ede20a5a126ca14ddf89219b7da3fd23d99ce71b61d5e46fd084387f"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/k1LoW/norman/releases/download/v0.8.0/norman_v0.8.0_linux_arm64.tar.gz"
      sha256 "330a7bbcb7b59becaf210980a7a0c52562a6def3b38dfc79149758e7c386a122"
    end
    if Hardware::CPU.intel?
      url "https://github.com/k1LoW/norman/releases/download/v0.8.0/norman_v0.8.0_linux_amd64.tar.gz"
      sha256 "480fd807b55b2da470e205e88cec59fb38cde29950145e4c658a1d57a35d645b"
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
