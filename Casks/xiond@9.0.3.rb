# Rebuild of the v9 release line with the current build workflow. Frozen: do not edit.
cask "xiond@9.0.3" do
  version "9.0.3"

  on_macos do
    on_arm do
      sha256 "eeab6ee3a25848e53af71f13fcc582794fcbf3d0496dcdae3146aae74d9b7700"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "86dc3a71a259d2398ec106ec4042c5039abf1928fb6084194dfad9f585723e24"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "e540946f017366919214741a5b6ee2cda39e6d872fd7c7c10c69404296f12410"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "813ec5c88f8d7223f74785430484c03d3e2dec86d29a2815e14b359c0113fb70"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_amd64.tar.gz"
    end
  end

  name "xiond@9.0.3"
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
