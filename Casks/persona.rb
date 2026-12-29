cask "persona" do
  version "0.28.0"
  sha256 "05ff9929ab5603a2b66c530101e62de898a4bbb7cfdcdaf2ff89871d51109533"

  url "https://github.com/nwverse/persona/releases/download/v#{version}/Persona-#{version}-mac-universal.dmg"
  name "Persona"
  desc "Desktop client for a self-hosted AI assistant and coding agents"
  homepage "https://github.com/nwverse/persona"

  auto_updates true
  depends_on macos: :sequoia

  app "Persona.app"
end
