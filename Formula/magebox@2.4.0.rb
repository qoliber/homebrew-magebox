# typed: false
# frozen_string_literal: true

class MageboxAT240 < Formula
  desc "Fast, native Magento development environment"
  homepage "https://magebox.dev"
  version "2.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/qoliber/magebox/releases/download/v#{version}/magebox-darwin-arm64"
      sha256 "8e34275114bb7b188e1853b659a9fa775040353581a350f9f214209009d5981b"
    end
    on_intel do
      url "https://github.com/qoliber/magebox/releases/download/v#{version}/magebox-darwin-amd64"
      sha256 "7d0240ea3c44d680d5166071b139e7d6605fe911c20027f258344f9deed40a83"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qoliber/magebox/releases/download/v#{version}/magebox-linux-arm64"
      sha256 "0a91b2604309c46f42e0d808aee6ef3adf7a6d3acaeb1b751afe244bced0110c"
    end
    on_intel do
      url "https://github.com/qoliber/magebox/releases/download/v#{version}/magebox-linux-amd64"
      sha256 "0ecf973aea84410034d5d66a30677261a3eb8fab5e03518f4f81a4ece01e805c"
    end
  end

  def install
    suffix = if OS.mac?
                 Hardware::CPU.arm? ? "darwin-arm64" : "darwin-amd64"
               else
                 Hardware::CPU.arm? ? "linux-arm64" : "linux-amd64"
               end
    bin.install "magebox-#{suffix}" => "magebox"
  end

  test do
    assert_match "MageBox", shell_output("#{bin}/magebox --version")
  end
end
