# TConf

TConf is a dotfile configuration repository designed to support a shared set of configurations across multiple environments (Workstation, Laptop, Personal Mac, Linux Desktop).

It uses **chezmoi** to manage configurations, allowing for a clean separation of shared configs, environment-specific templates, and private secrets.

## Architecture

The configuration is structured around **chezmoi**:

1. **Shared Configs**: Common configurations located in `chezmoi/dot_...` which are applied to all environments.
2. **Environment Specific**: Handled via chezmoi templates (`.tmpl` files) and data. The environment type (e.g., `personal` or `work`) is prompted during initialization, and variables are defined in `chezmoi/.chezmoidata/env.toml`.
3. **Private Configs**:
   - Managed via chezmoi's private file support (e.g., `chezmoi/private_dot_ssh/`).
   - Integrates with a separate `priv/` directory (cloned from a private repository, gitignored in `tconf`) for sensitive settings that shouldn't be in the public repo.

### Templating & Merging Strategy

TConf uses Chezmoi's built-in templating (based on Go `text/template`) to dynamically generate configurations.

Common environment variables, paths, aliases, and abbreviations are defined centrally in `chezmoi/.chezmoidata/env.toml` and injected into various configuration templates (like `bashrc.tmpl` or `config.fish.tmpl`).

For private configurations that cannot be committed to the public repo, templates use chezmoi's `include` or `stat` functions to optionally load files from the local `priv/` directory if they exist.

## Directory Structure

```
~/tconf/
├── chezmoi/              # Chezmoi source directory
│   ├── .chezmoi.toml.tmpl  # Chezmoi configuration template
│   ├── .chezmoidata/       # Chezmoi static data (env.toml)
│   ├── dot_bashrc          # Entry point for bash
│   ├── dot_config/         # Application configurations (bash, fish, git, jj, micro, etc.)
│   └── private_dot_ssh/    # SSH configuration template (includes private config)
├── priv/                 # Private configurations (manually cloned, gitignored)
├── lib/                  # Legacy core logic (deprecated)
└── setup.sh              # Legacy setup script (deprecated)
```



## How It Works: Chezmoi Integration

### Config Lock
The `.chezmoi.toml.tmpl` file contains:
```toml
sourceDir = "{{ .chezmoi.homeDir }}/tconf/chezmoi"
```
This ensures that subsequent `chezmoi` commands (like `chezmoi apply` or `chezmoi diff`) automatically use the `~/tconf/chezmoi` directory, regardless of where they are run from.

### Data Injection
Shared variables are defined in `chezmoi/.chezmoidata/env.toml` and can be accessed in templates using `.env.vars`, `.env.path`, etc.

## Management

- **Apply Changes**: After modifying files in `~/tconf/chezmoi`, apply them to your home directory:
  ```sh
  chezmoi apply
  ```
- **View Changes**: See what changes `chezmoi` would make without applying them:
  ```sh
  chezmoi diff
  ```
- **Edit Configurations**: You can edit files directly in `~/tconf/chezmoi` and then run `chezmoi apply`.

