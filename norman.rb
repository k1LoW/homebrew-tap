# typed: false
# frozen_string_literal: true

class Norman < Formula
  desc "Personal local butler for software errands, driven by a git ledger"
  homepage "https://github.com/k1LoW/norman"
  version "0.4.2"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/k1LoW/norman/releases/download/v0.4.2/norman_v0.4.2_darwin_arm64.zip"
      sha256 "dd61628efcc3c39375475c3751ce34989bf1d134bed895234f56508e38db86ed"
    end
    if Hardware::CPU.intel?
      url "https://github.com/k1LoW/norman/releases/download/v0.4.2/norman_v0.4.2_darwin_amd64.zip"
      sha256 "a16dd6b145daca19b507f14c1ce5cfa6c980961bca3dd7eb1be57d899e055143"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/k1LoW/norman/releases/download/v0.4.2/norman_v0.4.2_linux_arm64.tar.gz"
      sha256 "fdba450d7f0d11d5e782ba18279a188f67fef81634bf546282690954552cd2b3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/k1LoW/norman/releases/download/v0.4.2/norman_v0.4.2_linux_amd64.tar.gz"
      sha256 "3b3ced0d733fd0dc0f124e3efb4885529196f582ce35a82cebe99f8129b0f71a"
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
