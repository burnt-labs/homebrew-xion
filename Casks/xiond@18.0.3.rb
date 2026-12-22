# Rebuild of the v18 release line with the current build workflow. Frozen: do not edit.
cask "xiond@18.0.3" do
  version "18.0.3"

  on_macos do
    on_arm do
      sha256 "0eb1fa1a8e6c391fd7340e43fe1bbcd288a8a2d3bcea0a2462d9ec7f0673cb7f"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "2b91d6f279f7d40bb5ac7d6fa6a14884393df8a662440108fe6b5cef543294ae"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "665b472cbe0aab9abf3f53e24e13c010e31a1bd01887b70a286038dcae7ac99b"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "2720be6135c3789e00045419c1f8221415f507228ea8c6406c46b920cd326470"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_amd64.tar.gz"
    end
  end

  name "xiond@18.0.3"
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
