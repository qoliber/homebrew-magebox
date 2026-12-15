# typed: false
# frozen_string_literal: true

class MageboxAT223 < Formula
  desc "Fast, native Magento development environment"
  homepage "https://magebox.dev"
  version "2.2.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/qoliber/magebox/releases/download/v#{version}/magebox-darwin-arm64"
      sha256 "f28ec6657c41542fdcc74ef052094adbbb1369690419bfb86a986c10954e47af"
    end
    on_intel do
      url "https://github.com/qoliber/magebox/releases/download/v#{version}/magebox-darwin-amd64"
      sha256 "f29f6db642a3437d241f37d9514e47d5796a47d83265c78b11e61fa8e82f3fb5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qoliber/magebox/releases/download/v#{version}/magebox-linux-arm64"
      sha256 "8d98ba92c41f470c6b19cfccfdf51dd264e4697e89806edf1ce1e609b7dbe9ec"
    end
    on_intel do
      url "https://github.com/qoliber/magebox/releases/download/v#{version}/magebox-linux-amd64"
      sha256 "0cd83d07988066fdd0814e7cd21b7d3e607e0ad31180005ef7d492a3715a999f"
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
