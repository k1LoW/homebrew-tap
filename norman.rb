# typed: false
# frozen_string_literal: true

class Norman < Formula
  desc "Personal local butler for software errands, driven by a git ledger"
  homepage "https://github.com/k1LoW/norman"
  version "0.5.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/k1LoW/norman/releases/download/v0.5.0/norman_v0.5.0_darwin_arm64.zip"
      sha256 "c6a0ae511c27c69373f7a267fe395152aea330c46208fb45b7defeed7c5b97f9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/k1LoW/norman/releases/download/v0.5.0/norman_v0.5.0_darwin_amd64.zip"
      sha256 "f91840d4746212f3f8280d66fdc4bad257cb5c32681234b0a32b44dc49ae839b"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/k1LoW/norman/releases/download/v0.5.0/norman_v0.5.0_linux_arm64.tar.gz"
      sha256 "f26516bc68a0a6b7fbfc621966a523cb2f6e783dbb9b4039eafc9c7353c51fdf"
    end
    if Hardware::CPU.intel?
      url "https://github.com/k1LoW/norman/releases/download/v0.5.0/norman_v0.5.0_linux_amd64.tar.gz"
      sha256 "6ade43f43d3c0715ecbd2d4d87e385bb572ab5be4688bdbbd6b72671593911ab"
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
