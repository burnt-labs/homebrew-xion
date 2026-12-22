# Rebuild of the v23 release line with the current build workflow. Frozen: do not edit.
cask "xiond@23.0.1" do
  version "23.0.1"

  on_macos do
    on_arm do
      sha256 "9644bf6323d3ba4eb835db8d78346adbeb27bd345153e727140068e15186096d"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "a6d9c890d155b855cef07a077d211a9d751735f0a27b54b13b5c38df0e478c44"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "1759a3f98eef3fd876fca77a60616638fae73c69811f7bcef5dd976a80ec9b15"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "483f238d0573d0f50e6c0e84f2d6eddbd88d8df7a1077064c7c56f3e3163a378"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_amd64.tar.gz"
    end
  end

  name "xiond@23.0.1"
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
