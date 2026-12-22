# Rebuild of the v31 release line with the current build workflow. Frozen: do not edit.
cask "xiond@31.0.3" do
  version "31.0.3"

  on_macos do
    on_arm do
      sha256 "598109133e09583398c95ab344410afd3d3d56752d41109b198fd436d2cc00ab"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "fb792cbe112da4a69c274d41f15afe1c6cdc671f3db3550a0c655fd32fb4699e"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "bc83cc4f1b05bff9fa72b9bca1bd636873fff1562a007ff137dd500ae49ac555"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "2d79cc02591027a983da9099762af8939564ab24a9ae22ca57a3f296dd5440e8"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_amd64.tar.gz"
    end
  end

  name "xiond@31.0.3"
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
