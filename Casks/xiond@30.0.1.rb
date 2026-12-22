# Rebuild of the v30 release line with the current build workflow. Frozen: do not edit.
cask "xiond@30.0.1" do
  version "30.0.1"

  on_macos do
    on_arm do
      sha256 "af16527436d64718d166bc7e15dfd18c84b687d8e975aed5a24b243476ed1dae"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "40cac777320014c0a82f8a3bc60b581ef99c527104dda2914aa8981963b6efa2"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "a1a2d6cf0d6916fb81821c481ad9af5e2e771064c356d8bfaead433df8530474"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "c7a1d37ad72faa4d7acea57e8afd0db3ca31d87526277ce7921a4c8bfd2d9ec0"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_amd64.tar.gz"
    end
  end

  name "xiond@30.0.1"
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
