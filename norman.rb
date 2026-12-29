# typed: false
# frozen_string_literal: true

class Norman < Formula
  desc "Personal local butler for software errands, driven by a git ledger"
  homepage "https://github.com/k1LoW/norman"
  version "0.9.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/k1LoW/norman/releases/download/v0.9.0/norman_v0.9.0_darwin_arm64.zip"
      sha256 "1ccb23461bc2fdd6324b2a9431f8583f5f88870443c77a91ec72ca78195d0a77"
    end
    if Hardware::CPU.intel?
      url "https://github.com/k1LoW/norman/releases/download/v0.9.0/norman_v0.9.0_darwin_amd64.zip"
      sha256 "0def625cc8d43bb0afc3f2c2e2808b81b693428b273b242b0d24ba3f151ea9e8"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/k1LoW/norman/releases/download/v0.9.0/norman_v0.9.0_linux_arm64.tar.gz"
      sha256 "eb99175b517f0ad74805735bc56b328da5558a86dbb4bb532898b95e2d58af68"
    end
    if Hardware::CPU.intel?
      url "https://github.com/k1LoW/norman/releases/download/v0.9.0/norman_v0.9.0_linux_amd64.tar.gz"
      sha256 "3827e16d18c4446e5421a89319a91757b334e58ffb8ee2bf76ace06d675cd82f"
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
