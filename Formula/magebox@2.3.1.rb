# typed: false
# frozen_string_literal: true

class MageboxAT231 < Formula
  desc "Fast, native Magento development environment"
  homepage "https://magebox.dev"
  version "2.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/qoliber/magebox/releases/download/v#{version}/magebox-darwin-arm64"
      sha256 "fd5d3158ddc379ac37f31e31e99cd0f32435b961f801d6ea3905cac2b77c69e2"
    end
    on_intel do
      url "https://github.com/qoliber/magebox/releases/download/v#{version}/magebox-darwin-amd64"
      sha256 "39e2a10cfd8b077c87b52bbae0c9d8dc35fff081237067aad84378c49dd115e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qoliber/magebox/releases/download/v#{version}/magebox-linux-arm64"
      sha256 "ba2f1e91ce28962feb8f3e1e055132df26fb6bbad507517e6b76266826759476"
    end
    on_intel do
      url "https://github.com/qoliber/magebox/releases/download/v#{version}/magebox-linux-amd64"
      sha256 "49f74dcdc2d677e83084675d8524994ee0c332db625375b58a36df6d2b115c74"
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
