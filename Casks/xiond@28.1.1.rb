# Rebuild of the v28 release line with the current build workflow. Frozen: do not edit.
cask "xiond@28.1.1" do
  version "28.1.1"

  on_macos do
    on_arm do
      sha256 "d4e64990d3548dc80e71a2fc3601f5fb40051d9145afc27902aed51f129abd06"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "fdf6fc982073f4dacc10711c05e7fc5019ab03e1cc1513ea2582d50e9eae7ea4"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "312ad83db6cb682d6d2831d86435af19c61dbb4e8015695b8e603bbb94532582"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "8b14842ee8b7ba7dcbfdd50e26b1c6852d6176d969de17c613ad266909cf3687"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_amd64.tar.gz"
    end
  end

  name "xiond@28.1.1"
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
