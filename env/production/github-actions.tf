import {
  to = github_actions_organization_permissions.nextstrain
  id = "nextstrain"
}

# <https://github.com/organizations/nextstrain/settings/actions>
resource "github_actions_organization_permissions" "nextstrain" {
  enabled_repositories = "all"

  # <https://docs.github.com/en/organizations/managing-organization-settings/disabling-or-limiting-github-actions-for-your-organization#allowing-select-actions-and-reusable-workflows-to-run>
  allowed_actions      = "selected"
  allowed_actions_config {
    github_owned_allowed = true
    verified_allowed     = false
    patterns_allowed = [
      "aws-actions/configure-aws-credentials@*",
      "codecov/codecov-action@*",
      "conda-incubator/setup-miniconda@*",
      "dependabot/fetch-metadata@*",
      "docker/build-push-action@*",
      "docker/login-action@*",
      "docker/setup-buildx-action@*",
      "docker/setup-qemu-action@*",
      "mamba-org/provision-with-micromamba@*",
      "mamba-org/setup-micromamba@*",
      "pre-commit/action@v3.0.1",
      "ruby/setup-ruby@v1",
      "stefanzweifel/git-auto-commit-action@v4",
    ]
  }
}
