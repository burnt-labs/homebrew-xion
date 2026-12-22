# Rebuild of the v11 release line with the current build workflow. Frozen: do not edit.
cask "xiond@11.0.3" do
  version "11.0.3"

  on_macos do
    on_arm do
      sha256 "0b21b7955d6632d54d3c75356f6d3200bdb964a5651b6b6bb5b0ef80999026f7"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "a14a8846fd8c319f616017485c1585e713c78f7688da715a6a9a2cfc7be85e74"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "4edecd82d6502cff74eb1955662fdedbb551b56a83b29d215fdf3e64c1b5e389"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "b6236dcd7a1dcc044a2b66a3cef2630e7c8f94bac64442d83cdde40c7f47634b"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_amd64.tar.gz"
    end
  end

  name "xiond@11.0.3"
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
