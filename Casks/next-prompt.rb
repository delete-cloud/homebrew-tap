# This file was generated for next-prompt v0.1.0 and is updated automatically by GoReleaser.
cask "next-prompt" do
  name "next-prompt"
  desc "Next-prompt prediction engine for coding agents"
  homepage "https://github.com/delete-cloud/next-prompt"
  version "0.1.0"

  livecheck do
    skip "Auto-generated on release."
  end

  binary "next-prompt"

  on_macos do
    on_intel do
      url "https://github.com/delete-cloud/next-prompt/releases/download/v#{version}/next-prompt_#{version}_darwin_amd64.tar.gz"
      sha256 "f0c202434d516fa2639206a02436a72c465ea1d121de286127cdfd53cfebb83d"
    end
    on_arm do
      url "https://github.com/delete-cloud/next-prompt/releases/download/v#{version}/next-prompt_#{version}_darwin_arm64.tar.gz"
      sha256 "741fc16bc4f93deb900ad9442424f9593122f920e09e55bee8cfe6df94db181a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/delete-cloud/next-prompt/releases/download/v#{version}/next-prompt_#{version}_linux_amd64.tar.gz"
      sha256 "07c332a778056272c3bb0a2df6b3a4dbb187563dea89b87e3a0ab202fdf6a4f8"
    end
    on_arm do
      url "https://github.com/delete-cloud/next-prompt/releases/download/v#{version}/next-prompt_#{version}_linux_arm64.tar.gz"
      sha256 "5aee4fa6e6b4d93f3cfb44953fab80584911876c1e6aa5950f6f962cf93c6b36"
    end
  end

  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/next-prompt"]
    end
  end

  # No zap stanza required
end
