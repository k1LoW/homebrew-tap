# typed: false
# frozen_string_literal: true

class Norman < Formula
  desc "Personal local butler for software errands, driven by a git ledger"
  homepage "https://github.com/k1LoW/norman"
  version "0.6.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/k1LoW/norman/releases/download/v0.6.0/norman_v0.6.0_darwin_arm64.zip"
      sha256 "e814e458cc37cca0f259dc7ce0bf04d29db26d4486d9d41999d9f8b9f65d5a09"
    end
    if Hardware::CPU.intel?
      url "https://github.com/k1LoW/norman/releases/download/v0.6.0/norman_v0.6.0_darwin_amd64.zip"
      sha256 "da6e803fd439b33f836b4aaf80f990693ebba8c6f7950662af181e6c539720b9"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/k1LoW/norman/releases/download/v0.6.0/norman_v0.6.0_linux_arm64.tar.gz"
      sha256 "a3c1185117877c1c3476582c23b849181721a161976930180d592198797cac59"
    end
    if Hardware::CPU.intel?
      url "https://github.com/k1LoW/norman/releases/download/v0.6.0/norman_v0.6.0_linux_amd64.tar.gz"
      sha256 "87f5655636ffdfe098a9be95ac0432ae7e8891c578345e9337391c057c6b2374"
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
