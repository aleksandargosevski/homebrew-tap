class Dani < Formula
  desc "Keyboard-first calendar for Google Calendar and macOS calendars"
  homepage "https://github.com/aleksandargosevski/dani"
  url "https://github.com/aleksandargosevski/dani/releases/download/v0.2.1/Dani-0.2.1.zip"
  sha256 "2b9526967d0b621d72dbf51689b5ea49039241b291e4da70eb5f00e203b98f8b"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    # Homebrew enters an archive's single top-level directory, which here is Dani.app itself.
    source = File.directory?("Contents") ? "." : "Dani.app"
    (prefix/"Dani.app").install Dir["#{source}/*"]
  end

  def caveats
    <<~EOS
      Make Dani visible to Spotlight, Raycast and the Dock:
        ln -sfn #{opt_prefix}/Dani.app /Applications/Dani.app

      The link keeps pointing at the newest version after brew upgrade.
      Shortcuts live in ~/.config/dani/keybindings.json.
    EOS
  end

  test do
    assert_path_exists prefix/"Dani.app/Contents/MacOS/Dani"
  end
end
