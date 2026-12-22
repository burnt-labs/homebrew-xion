# Rebuild of the v22 release line with the current build workflow. Frozen: do not edit.
cask "xiond@22.0.1" do
  version "22.0.1"

  on_macos do
    on_arm do
      sha256 "b9d2cd4fcf53aec55df222abc58a8482a458dc19fc8be97280174636133e4051"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "775b7126e73c1d09d2622130937594eb34a22d1c683811e5519849c0bb8e5c7b"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "6db043288c2b42ceac978a4068962c53c32db48177ff9ccfddf612088bf30248"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "64b5dc419ac13d29be13988a7c5cf4aeac5304c6cd7d9c9dbba909f5fc64969f"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_amd64.tar.gz"
    end
  end

  name "xiond@22.0.1"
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
