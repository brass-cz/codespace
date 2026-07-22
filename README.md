# Brass Codespace

A GitHub Codespaces template for developing in the
[Brass](https://github.com/brass-cz/brass) language entirely in your browser.

When a Codespace starts, the following are set up automatically:

- Installs the Brass toolchain (brass / czpm / czls / czfmt) into `~/.brass`
- Adds `~/.brass/bin` to `PATH`
- Generates a czpm project in the `project/` directory (`czpm new project`)
- Installs the VS Code extension [cordx56.brass-extension](https://marketplace.visualstudio.com/items?itemName=cordx56.brass-extension)

## Usage

[![Open in GitHub Codespaces](https://github.com/codespaces/badge.svg)](https://codespaces.new/cordx56/brass-code-space)

1. Create a Codespace from the badge above
   (or copy the repository as your own via "Use this template")
2. Once started, the editor opens with `project/` as the workspace
3. `czpm` commands are available right away in the integrated terminal

```sh
czpm run      # build and run (prints "Hello, project!")
czpm check    # type-check
czpm fmt      # format
```

## Pinning the toolchain version

The latest release (`latest`) is installed by default.
To pin a specific version, change `containerEnv.BRASS_VERSION` in
`.devcontainer/devcontainer.json` to the desired tag.
