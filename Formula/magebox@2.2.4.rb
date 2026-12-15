# typed: false
# frozen_string_literal: true

class MageboxAT224 < Formula
  desc "Fast, native Magento development environment"
  homepage "https://magebox.dev"
  version "2.2.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/qoliber/magebox/releases/download/v#{version}/magebox-darwin-arm64"
      sha256 "2a4b88782610eb50b65405425f55ed0b85c6a39441c175b5e661e75b7c39009d"
    end
    on_intel do
      url "https://github.com/qoliber/magebox/releases/download/v#{version}/magebox-darwin-amd64"
      sha256 "c6d89e0d1ee1ad79d10866529f46833cd013f4134b7d27d06622d9c153c546d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qoliber/magebox/releases/download/v#{version}/magebox-linux-arm64"
      sha256 "22a5f666f3c205e7b47c7b56ec8292c4fe386c7a2779e685f3a20492eb378726"
    end
    on_intel do
      url "https://github.com/qoliber/magebox/releases/download/v#{version}/magebox-linux-amd64"
      sha256 "2b66e741e4ac6ab909aa73135a2ed4c8dbda6ede8b6bfa8843ee5ec2b87e5c83"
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
