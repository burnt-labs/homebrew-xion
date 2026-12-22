# Rebuild of the v27 release line with the current build workflow. Frozen: do not edit.
cask "xiond@27.0.0" do
  version "27.0.0"

  on_macos do
    on_arm do
      sha256 "a50f0c5a88f8eeb9a9a2d7cb8ba5f310323c1e8295a11d5f71625173ced299a8"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "447c4085ea5e927abd318bda2807ed6b40a30c7ece6f3fa0fa89a5740f97886a"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "0b2e07d95bc1e57221407729716c00c094904aae58023a0b5555445f50f0ec02"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "66d1ca043d75b8df0a6e70c4ed2778026d4f18c6319e71f4cce382737351c2dd"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_amd64.tar.gz"
    end
  end

  name "xiond@27.0.0"
  desc "Xiond is the Cosmos SDK based blockchain cli/daemon for the Xion Network."
  homepage "https://xion.burnt.com/"

  livecheck do
    skip "Legacy release."
  end

  binary "xiond"

  postflight do
    if OS.mac?
      system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{staged_path}/xiond"]
    end
  end

  zap :not_required
end
