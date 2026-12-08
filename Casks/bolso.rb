cask "bolso" do
  version "2.0.0"
  sha256 "01f4f8a36ce466b850d14e7a49235ed3274843bed37cce540879aec108ff17f0"

  url "https://github.com/aolivma/bolso/releases/download/v#{version}/Bolso-#{version}.zip"
  name "Bolso"
  desc "Gerenciador de área de transferência local-first"
  homepage "https://github.com/aolivma/bolso"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Bolso.app"

  # O bloco legado é intencional: o sandbox dos postflight_steps bloqueia o
  # LaunchServices, então ele é a única forma de abrir o app ao final da
  # instalação. Também removemos a quarentena do app assinado ad-hoc.
  postflight do
    system_command "/usr/bin/xattr",
                   args:         ["-r", "-d", "com.apple.quarantine", "#{appdir}/Bolso.app"],
                   must_succeed: false,
                   print_stderr: false
    system_command "/usr/bin/open",
                   args:         ["#{appdir}/Bolso.app"],
                   must_succeed: false,
                   print_stderr: false
  end

  uninstall quit: "com.bolso.app"

  zap trash: [
    "~/Library/Application Support/Bolso",
    "~/Library/Caches/com.bolso.app",
    "~/Library/LaunchAgents/com.bolso.app.login.plist",
    "~/Library/Preferences/com.bolso.app.plist",
    "~/Library/Saved Application State/com.bolso.app.savedState",
  ]

  caveats <<~EOS
    O Bolso é distribuído sem assinatura Developer ID nem notarização da Apple.
    Este cask remove a quarentena na instalação e abre o app ao final.
    Se o macOS ainda bloquear o app, execute:
      xattr -dr com.apple.quarantine "/Applications/Bolso.app"
  EOS
end
