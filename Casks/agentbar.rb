cask "agentbar" do
  version "1.70.0"
  sha256 "79de19ea3dc98d0e7a55a9281fd8473f2f4d3dcdb8edeb85ce16b1b2e487c327"

  url "https://github.com/michalstrnadel/AgentBar/releases/download/v#{version}/AgentBar.app.zip"
  name "AgentBar"
  desc "Menu bar item and Dynamic Island for all your AI coding agents"
  homepage "https://github.com/michalstrnadel/AgentBar"

  depends_on macos: :monterey

  app "AgentBar.app"

  # The OpenCode plugin lives outside ~/.agentbar because OpenCode loads plugins
  # only from its own directory; hook entries merged into other agents' configs
  # stay for the user to remove (see the README's Uninstall section).
  zap trash: [
    "~/.agentbar",
    "~/.config/opencode/plugins/agentbar.js",
  ]

  caveats <<~EOS
    First launch installs Claude Code hooks into ~/.claude/settings.json.
    Start a NEW agent session afterwards to see it in the menu bar.
  EOS
end
