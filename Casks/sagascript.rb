# frozen_string_literal: true

# https://github.com/Magnus-Gille/sagascript/releases
cask 'sagascript' do
  version '1.4.9'
  sha256 'fd8cd395fa1b4c2a568b8a795b261c3ef38735fc6f4100697ad1abea072af27e'

  url "https://github.com/Magnus-Gille/sagascript/releases/download/v#{version}/Sagascript.dmg"
  name 'Sagascript App'
  desc 'Privacy-first dictation, transcription with local Whisper models'
  homepage 'https://github.com/Magnus-Gille/sagascript'

  depends_on macos: :sonoma

  app 'Sagascript.app'

  zap trash: '~/Library/Application Support/Sagascript'

  def caveats
    <<~NOTE
      👉 Note!!
      This is not the official Cask from the creator of `Sagascript`.

      Kudos to Magnus Gille for creating this tool. 👍
    NOTE
  end
end
