# GitHub Actions CLI (`ghactl`) GitHub Action

<!-- actdocs:start -->
## Description

Installs GitHub Actions CLI (`ghactl`).

## Inputs

| Name | Description | Default | Required |
| :--- | :---------- | :------ | :------: |
| token | GitHub token to use for authentication. | `${{ github.token }}` | yes |
| version | Version of `ghactl` to install; defaults to `latest`. | `latest` | no |

<!-- actdocs:end -->
