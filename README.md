# homebrew-tap

Tap pessoal do [Bolso](https://github.com/aolivma/bolso), um gerenciador de área
de transferência local-first para macOS.

## Instalação

Requer macOS 13 ou superior.

```bash
brew tap aolivma/tap
brew install --cask bolso
```

O cask abre o Bolso automaticamente ao final da instalação. O app não é
notarizado pela Apple e o cask remove o atributo de quarentena; se o macOS
ainda bloquear o app, execute:

```bash
xattr -dr com.apple.quarantine /Applications/Bolso.app
```

## Atualizar

```bash
brew upgrade --cask bolso
```

## Desinstalar

```bash
brew uninstall --cask bolso       # preserva o histórico
brew uninstall --zap --cask bolso # remove também os dados
```
