# Rebuild of the v29 release line with the current build workflow. Frozen: do not edit.
cask "xiond@29.0.2" do
  version "29.0.2"

  on_macos do
    on_arm do
      sha256 "09e06b1fdb2e0965e0881901c6917853fc37df1f86f30eac47da0c1d15defb9e"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "98fd0c7772953dd6c68b0fbefb541ccb436a526b7c959c51c564d0015495ee08"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "a2469112cf73c7095a3a25999a24e9230565684774bf946794b83b0fac4a47f2"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "b2bc54c6f488b2ce668bae460002ccfc380ca5d59a6c2c3e703d450c35a63959"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_amd64.tar.gz"
    end
  end

  name "xiond@29.0.2"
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
