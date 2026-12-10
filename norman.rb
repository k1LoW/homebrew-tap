# typed: false
# frozen_string_literal: true

class Norman < Formula
  desc "Personal local butler for software errands, driven by a git ledger"
  homepage "https://github.com/k1LoW/norman"
  version "0.4.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/k1LoW/norman/releases/download/v0.4.0/norman_v0.4.0_darwin_arm64.zip"
      sha256 "08d558443e778cf7e6dec0ab8e348260e6a8cb5fbd0348c7eb6903a1ab6ee20d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/k1LoW/norman/releases/download/v0.4.0/norman_v0.4.0_darwin_amd64.zip"
      sha256 "436308acccf077d25fb27e775a08e43731e2f3f325f1b465e90bda2928eed2dd"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/k1LoW/norman/releases/download/v0.4.0/norman_v0.4.0_linux_arm64.tar.gz"
      sha256 "3023b9948e727cafac3b64756ba3e59180d5592282908ec1f9e8cdfd76e666a4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/k1LoW/norman/releases/download/v0.4.0/norman_v0.4.0_linux_amd64.tar.gz"
      sha256 "4abee39410387e88d6551cebdbf4a9f6d082fd08fb7044046307aa89a540a60c"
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
