 # fetch-help.nvim

A Neovim plugin for accessing external library documentation without leaving the editor.
The goal of fetch-help is to bring external documentation sources into a Neovim help-style workflow.

Fetch-help fetches documentation from external sources, converts it into native Vim help files, generates help tags
and integrates it with Neovim's built-in `:help` system.

It first downloads and converts documentation into Vim help files.
It converts them vimdoc format using pandoc, and a modified version
of the [@kdheepak/panvimdoc](https://github.com/kdheepak/panvimdoc) automation as the writer.
Once generated, the documentation becomes available through Neovim's built-in `:help` command.

This architecture allows multiple documentation formats to share the same rendering pipeline.

## Current Features

- Fetches documentation from supported sources.
- Renderer that generates native Vim help files and helptags automatically.
- Table of Contents with vim link generation.
- Automatic caching.
- Configurable documentation sources.

## Requirements

Ensure that pandoc is is installed and included in your path.

## Usage

```vim
:Fetch <source> <page>
```

## Examples

### Example Config:
```lua

require("fetch-help").setup({
    sources = {
        nix_any = {
            name = "nixos-anywhere",
            description = "Install NixOs everywhere via SSH"
            fetcher = "github",
            repo = "nix-community/nixos-anywhere",
            branch = "main",
            doc_path = "docs",
            default_lang = "nix",
            format = "markdown",
            extension = ".md",
        },
    },
})
```

### Example Workflow:
```vim
:Fetch nix_any quickstart
```
Fetches:
```
github.com/nix-community/nixos-anywhere/docs/quickstart.md
```

and allows for the usage of:
```vim
:help nix_any.quickstart
```
to access documentation inside Neovim.

## Supported Sources

- Github files 
- Mediawiki pages

## Project Roadmap

- Additional fetchers
- Downloading entire documentation sets
- Improved cache management
- Improved config API

## Project Status

fetch-help is currently in active development and the API may change while additional
documentation formats and source backends are implemented.
