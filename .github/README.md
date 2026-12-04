# Dotfiles

Shared configuration for zsh, fzf, Starship, LazyVim, Zellij, and Yazi. The Neovim lockfile pins the plugin revisions so hosts can run the same setup.

## Set up a host

1. Install Git, [yadm](https://yadm.io/docs/install), and zsh with your package manager. Install the applications you plan to use. For LazyVim, you’ll need a current Neovim, a C compiler, and the Tree-sitter CLI. See the [LazyVim requirements](https://www.lazyvim.org/) for more details.
2. Clone the repository as your regular user.

   ```sh
   yadm clone https://github.com/ikester/dotfiles.git
   yadm status --short
   ```

   Yadm checks out the files under your home directory. If a local file already exists with different contents, yadm leaves it in place. Review those differences with `yadm diff` and back up any local settings you want to replace.
3. If you want zsh as your login shell, run `chsh -s "$(command -v zsh)"`. Start a new login session to load the shell configuration.
4. If you use LazyVim, open `nvim` and let the initial plugin install finish. Then run `:Lazy restore` to apply the committed pins.

## Keep it in sync

Pull updates from the remote you cloned.

```sh
yadm pull --ff-only
```

When `lazy-lock.json` changes, run `:Lazy restore` in Neovim to apply the new plugin revisions. The same restore can run from a shell.

```sh
nvim --headless '+Lazy! restore' +qa
```

If you maintain a fork, make config changes in one checkout, then stage, commit, and push with yadm. Run `:Lazy update` there when you want to update plugins, then include `.config/nvim/lazy-lock.json` in the commit. Pull and restore on the other hosts. [lazy.nvim lockfile workflow](https://lazy.folke.io/usage/lockfile)
