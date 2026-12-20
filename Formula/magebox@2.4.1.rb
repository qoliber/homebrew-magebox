# typed: false
# frozen_string_literal: true

class MageboxAT241 < Formula
  desc "Fast, native Magento development environment"
  homepage "https://magebox.dev"
  version "2.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/qoliber/magebox/releases/download/v#{version}/magebox-darwin-arm64"
      sha256 "c1fe9acb1fb97f6d7fd98a2c7e764acc338a0cf75ddb5a8066b93c915872e9f2"
    end
    on_intel do
      url "https://github.com/qoliber/magebox/releases/download/v#{version}/magebox-darwin-amd64"
      sha256 "d08102f775b15fa1e4bfa2bdb4259bdc8907e6a1b1cded1c82297aa51259f906"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qoliber/magebox/releases/download/v#{version}/magebox-linux-arm64"
      sha256 "e6cffb3663bd9bf56ee614cc36c25b28fb33c8431b2e281f080578acf710c098"
    end
    on_intel do
      url "https://github.com/qoliber/magebox/releases/download/v#{version}/magebox-linux-amd64"
      sha256 "ca8073ee85dfdf67dfe808c468003564b4113d71b2ed6b75e8352a0cef4fa5f2"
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
