cask "voice-prompt" do
  arch arm: "aarch64", intel: "x64"

  version "0.5.0"
  sha256 arm:   "d6550be98c1a9032c0a9804124a13856df9b67e4d048e6674cacda05ce75e6bd",
         intel: "b21d9554656b8a915e629b502b1e70ecd2f6e20b1dd4a70a190c4f30bb576e3c"

  url "https://github.com/efeecllk/voice-prompt/releases/download/v#{version}/Voice.Prompt_#{version}_#{arch}.dmg"
  name "Voice Prompt"
  desc "Dictation at the cursor with live translation to English"
  homepage "https://github.com/efeecllk/voice-prompt"

  app "Voice Prompt.app"

  caveats <<~EOS
    Click the menu bar icon, allow the microphone and Accessibility, and speak.

    On macOS 26 and later speech is recognised on your Mac, without an API key.
    On earlier versions, add a key from OpenAI or Groq in Settings.
  EOS

  zap trash: [
    "~/Library/Application Support/com.voiceprompt.app",
    "~/Library/Caches/com.voiceprompt.app",
    "~/Library/Preferences/com.voiceprompt.app.plist",
    "~/Library/Saved Application State/com.voiceprompt.app.savedState",
  ]
end
