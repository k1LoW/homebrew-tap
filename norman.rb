# typed: false
# frozen_string_literal: true

class Norman < Formula
  desc "Personal local butler for software errands, driven by a git ledger"
  homepage "https://github.com/k1LoW/norman"
  version "0.5.1"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/k1LoW/norman/releases/download/v0.5.1/norman_v0.5.1_darwin_arm64.zip"
      sha256 "3b6926f4fbc62c5336f1380d7d7a80cd9c49baf17c9055a228cda3b96a04c851"
    end
    if Hardware::CPU.intel?
      url "https://github.com/k1LoW/norman/releases/download/v0.5.1/norman_v0.5.1_darwin_amd64.zip"
      sha256 "6540fb88e9104d61d66339c9ba183c6ae1a6ab17c364aa59313d7309b6275c25"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/k1LoW/norman/releases/download/v0.5.1/norman_v0.5.1_linux_arm64.tar.gz"
      sha256 "8e873bc33abb71c38d6e204ac3aff4a11ee0f644f3fa81cd37659de4bd060b03"
    end
    if Hardware::CPU.intel?
      url "https://github.com/k1LoW/norman/releases/download/v0.5.1/norman_v0.5.1_linux_amd64.tar.gz"
      sha256 "7db3d1ed26ef76efe8f406d109b78c465a1206cb912faa83174a7bb1170cbee7"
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
