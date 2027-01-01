<p align="center">
  <img src="vscode/static/logo/logo.png" width=100/>
</p>

# Sonder

A dark theme focused on the essentials.

![Rust Screenshot](vscode/static/rust-screenshot.png)

| Theme                | Install                                                                                                         |
| -------------------- | --------------------------------------------------------------------------------------------------------------- |
| [VSCode](vscode)     | [Visual Studio Marketplace](https://marketplace.visualstudio.com/items?itemName=jmg-duarte.sonder)              |
| [Zed](zed)           | "Sonder" in the Zed extensions page                                                                             |
| [Zellij](zellij)     | [Copy the theme file](zellij/README.md#installation)                                                            |
| [Ghostty](ghostty)   | [Copy the theme file](ghostty/README.md#installation)                                                           |

Each directory carries its own license: the Zed extension is GPL-3.0, everything else is MIT.

## Releasing

Themes are versioned independently, with tags named `<theme>-v<version>`:

```sh
scripts/release.sh zed 0.1.5
git push origin main zed-v0.1.5
```

The first command bumps the manifest, commits and tags. Pushing the tag creates a GitHub release with the theme's files attached. Push at most three tags at a time, GitHub doesn't trigger workflows for more than that.

The workflow then publishes the themes that have a registry:

- **VSCode**: to the Marketplace, through a [Trusted Publishing](https://code.visualstudio.com/api/working-with-extensions/publishing-extension#publish-with-github-actions-and-trusted-publishing) policy for `release.yml` on the `jmg-duarte` publisher
- **Zed**: as a PR to [zed-industries/extensions](https://github.com/zed-industries/extensions), using the `COMMITTER_TOKEN` secret, a personal access token with the `public_repo` and `workflow` scopes
