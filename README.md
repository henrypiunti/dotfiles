# dotfiles

Minhas configurações de terminal no Ubuntu.

## O que tem aqui

| Pasta | Conteúdo |
|---|---|
| `zsh/` | `.zshrc`: Oh My Zsh com o tema `robbyrussell` e os plugins `git`, `sudo`, `z`, `zsh-autosuggestions` e `zsh-syntax-highlighting` |
| `kitty/` | Configuração do [Kitty](https://sw.kovidgoyal.net/kitty/): fonte JetBrains Mono, tema Nord, abas powerline, atalhos para dividir a tela |
| `xdg/` | Define o Kitty como terminal padrão (Ctrl+Alt+T) |

## Instalação

```bash
git clone https://github.com/henrypiunti/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

O script instala zsh, Kitty, Oh My Zsh e os plugins, e cria links simbólicos da sua pasta pessoal para os arquivos deste repositório. Arquivos que já existirem são guardados com o sufixo `.backup.<data>`.

A fonte **JetBrains Mono** precisa ser instalada à parte.

## Atalhos do Kitty

| Ação | Atalho |
|---|---|
| Nova aba | `Ctrl+Shift+T` |
| Dividir ao lado / embaixo | `Ctrl+Shift+D` / `Ctrl+Shift+E` |
| Ir para o painel vizinho | `Alt+setas` |
| Redimensionar painel | `Ctrl+Shift+R` |
| Alternar layout | `Ctrl+Shift+L` |
| Fechar painel | `Ctrl+Shift+W` |
| Recarregar configuração | `Ctrl+Shift+F5` |
