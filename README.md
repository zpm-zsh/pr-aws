# pr-aws

Prompt segment for ZSH that shows the active AWS profile (`$AWS_PROFILE`, or `$AWS_VAULT` when it is unset) and, optionally, the region (`$AWS_REGION`, or `$AWS_DEFAULT_REGION`).

It sets the global variable `pr_aws`, empty when no profile is active.

### Example

```sh
PROMPT='$pr_aws ...REST OF PROMPT'
```

## Settings

Set these before the prompt is drawn; they are read on every prompt.

| Variable | Default | Description |
|---|---|---|
| `PR_AWS_SYMBOL` | `󰸏` (U+F0E0F, nf-md-aws) | Symbol before the profile |
| `PR_AWS_SHOW_REGION` | `0` | Set to `1` to show the region in parentheses after the profile |

## Prerequisites

This plugin depends on [zsh-colors](https://github.com/zpm-zsh/colors). The default symbol needs a [Nerd Font](https://www.nerdfonts.com/).

## Installation

Add `zpm load zpm-zsh/pr-aws` into your `.zshrc`.
