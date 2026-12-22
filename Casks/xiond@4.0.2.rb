# Rebuild of the v4 release line with the current build workflow. Frozen: do not edit.
cask "xiond@4.0.2" do
  version "4.0.2"

  on_macos do
    on_arm do
      sha256 "6973c71b33e42e25e932f80e9d21d2eef5b25e4e0aaab017c694b92209477b75"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "989401d42a7e09850eeb8a7f35ef74e3164213fa05952b6c96b5861b10883164"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "acf504daf89d1db9e1d4cc899737cbd3fed3c01b14325512b7188dc287fdf0f3"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "29454388cc580478be69f239dc861d27c406e721462c0834f2c4b8a88898d21a"
      url "https://github.com/burnt-labs/xion/releases/download/v#{version}/xiond_#{version}_linux_amd64.tar.gz"
    end
  end

  name "xiond@4.0.2"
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
