# Neovim

Personal Neovim configuration managed as a Stow package.

## Theme

Uses [sainnhe/everforest](https://github.com/sainnhe/everforest) in Dark Medium,
with an opaque `#2d353b` background, low UI contrast and no italics. Lualine
uses the matching theme; indentation guides follow the `Whitespace` highlight.
The existing layout, keymaps and statusline sections are preserved.

Everforest is the only theme activated at startup. Vague, Rose Pine,
Brightburn and Darcula remain available through `:colorscheme`.
Open a new Neovim instance to load the configuration. `:lua ColorMyPencils()`
restores Everforest after trying another installed theme.

Local `ColorScheme` overrides borrow Rose Pine's bold emphasis for titles,
statements and builtin symbols while preserving Everforest colors. Italics
remain disabled as in the previous Rose Pine setup. Directories use Everforest
aqua (`#7fbbb3`) in bold, including Netrw, instead of the default green.
Netrw's trailing directory `/` uses the same style as the directory name;
executable and symlink markers keep their own highlighting.
Overrides reapply whenever Everforest is selected.

## Requirements

- Neovim >= 0.12
- `git`
- `ripgrep`
- GNU Stow
- `tree-sitter-cli`

## Installation

Run Stow from the parent directory of this repository:

```bash
stow nvim
```

`lazy.nvim` is bootstrapped automatically on the first launch. Plugins and
language parsers may require network access during initial setup.

## Treesitter

Parsers are configured in `lua/plugins/nvim-treesitter.lua`. Update them with:

```vim
:TSUpdate
```

The configuration includes local Markdown and Bash injection-query overrides
for Neovim 0.12. They avoid a `range()` error caused by incompatible capture
node handling in Treesitter directives. Do not remove those overrides unless
the related upstream compatibility issue has been resolved.

For diagnostics, use:

```vim
:checkhealth nvim-treesitter
```
