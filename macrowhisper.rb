class Macrowhisper < Formula
  desc "Automation helper application for Superwhisper dictation app"
  homepage "https://github.com/ognistik/macrowhisper"
  url "https://github.com/ognistik/macrowhisper/releases/download/v2.4.0/macrowhisper-2.4.0-macos.tar.gz"
  sha256 "aa6d97bedd63fc0345e7c0931f01f8ef61cb45162af77591c35c2ad715167c49"
  license "GPL-3.0"
  head "https://github.com/ognistik/macrowhisper.git", branch: "main"

  depends_on :macos
  
  def install
    bin.install "bin/macrowhisper"
    share_dir = share/"macrowhisper"
    share_dir.install "share/macrowhisper/macrowhisper-schema.json"
    share_dir.install "share/macrowhisper/editor"
  end

  test do
    # Test basic functionality
    assert_match "macrowhisper version 2.4.0", shell_output("#{bin}/macrowhisper --version")
    
    # Test help command
    assert_match "Usage: macrowhisper", shell_output("#{bin}/macrowhisper --help")
    
    # Test config management
    assert_match "Config path", shell_output("#{bin}/macrowhisper --get-config")
    
    # Test that schema file is installed
    schema_path = share/"macrowhisper/macrowhisper-schema.json"
    assert_predicate schema_path, :exist?, "JSON schema file should be installed"

    # Test that the connected editor entry point and built assets are installed
    editor_index = share/"macrowhisper/editor/index.html"
    assert_predicate editor_index, :exist?, "Editor entry point should be installed"

    editor_assets = share/"macrowhisper/editor/assets"
    asset_files = Dir[(editor_assets/"**/*").to_s].select { |path| File.file?(path) }
    assert_operator asset_files.length, :>, 0, "Editor assets should be installed"
  end

  def caveats
    <<~EOS
      To use macrowhisper:
      
      1. First, configure it by running:
        macrowhisper --reveal-config
      
      2. Verify correct Superwhisper folder path and/or other basic settings
      
      3. Install as a system service (to run in background):
        macrowhisper --start-service
      
      Or run macrowhisper directly:
        macrowhisper

      IMPORTANT: If upgrading, start or restart service
        macrowhisper --restart-service
      
      For more information and documentation, visit:
      https://by.afadingthought.com/macrowhisper
    EOS
  end
end 