# Rebuild of the v17 release line with the current build workflow. Frozen: do not edit.
cask "xiond@17.1.2" do
  version "17.1.2"

  on_macos do
    on_arm do
      sha256 "06d854d0ca4acfe77cbea88d831c39b2c1df42112ab1bdad51e45c0010f64be4"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "6c75f69bf1a00735f03d28e80608d47fdd802b819842e9d6d7be3e77fcfbcb69"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "a31a6ce2e1bc994401ee41d9ee3b16b8cb495a462ff20efacaa41750e3a6281f"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "e92b5582f7b3383676d79a4fad035b49c75cc4b2f01be816b89130f70769f478"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_amd64.tar.gz"
    end
  end

  name "xiond@17.1.2"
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
