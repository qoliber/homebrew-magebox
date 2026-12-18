# typed: false
# frozen_string_literal: true

class MageboxAT230 < Formula
  desc "Fast, native Magento development environment"
  homepage "https://magebox.dev"
  version "2.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/qoliber/magebox/releases/download/v#{version}/magebox-darwin-arm64"
      sha256 "ec1d58af775d85407636fd5152aa013cca0bf8601e6fe250d0c5be779bb8758b"
    end
    on_intel do
      url "https://github.com/qoliber/magebox/releases/download/v#{version}/magebox-darwin-amd64"
      sha256 "3a611ac40e8446faf735e0bc85289e2756d05457134316d0b0ce93abd1981bbb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qoliber/magebox/releases/download/v#{version}/magebox-linux-arm64"
      sha256 "94957f85d8e48730bffb05e19791d8bdad50f87f47b166d1e6dd2490568543c7"
    end
    on_intel do
      url "https://github.com/qoliber/magebox/releases/download/v#{version}/magebox-linux-amd64"
      sha256 "5d06e2f436053fe583aed606330e47db1c52e5d681ade1366fccd6cde1c0646b"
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
