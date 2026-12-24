# Nextstrain infrastructure

Terraform configurations and related data and code for managing Nextstrain
infrastructure on AWS, GitHub, and DNSimple (and maybe eventually Heroku and
more).

This repository is for shared or cross-project infrastructure.
Project-specific infrastructure for nextstrain.org is managed by [Terraform
configurations in that repository][nextstrain.org's Terraform documentation].

[nextstrain.org's Terraform documentation]: https://docs.nextstrain.org/projects/nextstrain-dot-org/page/terraform.html


## Synopsis

One time initialization for the configuration:

    terraform -chdir=env/production init

See what needs doing to bring actual resources into alignment with the current
configuration:

    terraform -chdir=env/production plan -out=plan

Make those changes so:

    terraform -chdir=env/production apply plan

> [!IMPORTANT]
> You'll need permissions in your ambient environment for the following providers:
>
> 1. [AWS provider][]. Needs broad admin-level access to read and modify
>    resources in our account. Permissions can be provided via [environment
>    variables][].
>
> 2. [GitHub provider][]. Requires an organization owner.
>    Permissions can be provided via GitHub CLI or a `GITHUB_TOKEN` environment
>    variable with the following fine-grained token permissions on our repos:
>
>    - `actions:write`
>    - `administration:write`
>
>    and on our organization:
>
>    - `administration:write`
>
> 3. [DNSimple provider][]. Permissions can be provided via a
>    `DNSIMPLE_TOKEN` environment variable (an [account API access token][]).
>
> Please step cautiously and be careful when using these credentials!

[AWS provider]: https://registry.terraform.io/providers/hashicorp/aws/latest
[environment variables]: https://docs.aws.amazon.com/cli/latest/userguide/cli-configure-envvars.html
[GitHub provider]: https://registry.terraform.io/providers/integrations/github/latest/docs
[DNSimple provider]: https://registry.terraform.io/providers/dnsimple/dnsimple/latest/docs
[account API access token]: https://app.dnsimple.com/a/79981/account/api_tokens

## Documentation

To come.  For now, refer to [nextstrain.org's Terraform documentation][].  The
set ups are similar, though not identical.

One notable difference is that this repository uses [`import {}` blocks][]
instead of the [`terraform import` command][] to bring existing resources into
the fold.  It's a much nicer experience that's harder to mess up and requires
less understanding about Terraform state management.

[`import {}` blocks]: https://developer.hashicorp.com/terraform/language/import
[`terraform import` command]: https://developer.hashicorp.com/terraform/cli/commands/import


### Merging PRs; when to apply changes

In general, please merge PR topic branches to `main`, push `main` to GitHub,
and _then_ plan and apply the changes (as in the synopsis above).  This ensures
that any changes to `main` in the meantime are properly incorporated with the
PR's changes.


### How to add a new pathogen repository for use with `pathogen-repo-build`

Some changes are necessary to support a repository's use of our [centralized
pathogen-repo-build.yaml GitHub Actions workflow](https://github.com/nextstrain/.github/blob/HEAD/.github/workflows/pathogen-repo-build.yaml.in).

1. Add the repository by its short name to the `pathogen_repos` variable in
   `env/production/locals.tf`.  In most cases, this will be a line like:

   ```hcl
   "repo-name" = ["repo-name"],
   ```

2. Check if the repo is configured to use an immutable subject claim by
   inspecting the relevant checkbox at `https://github.com/nextstrain/<repo-name>/settings/actions/oidc-configuration`.
   If the box is checked, add an entry under the `repo_ids` variable in
   `env/production/locals.tf`. Instructions are in the comment above the
   variable.

3. Plan, review, and apply changes using the `terraform` command.  See synopsis
   above, as well as [nextstrain.org's Terraform documentation][].

   The plan summary should be "4 to add, 1 to change, 0 to destroy".  Added
   should be:

     - `aws_iam_policy.NextstrainPathogen["repo-name"]`
     - `aws_iam_role.GitHubActionsRoleNextstrainRepo["repo-name"]`
     - `github_actions_repository_oidc_subject_claim_customization_template.nextstrain["repo-name"]`
     - `github_repository_topics.pathogen["repo-name"]`

   Changed should be:

     - `aws_iam_role.GitHubActionsRoleNextstrainBatchJobs`, a new condition
       value entry like `repo:nextstrain/repo-name:*:job_workflow_ref:…`.


## Rule of thumb

_from [previous discussion](https://github.com/nextstrain/nextstrain.org/issues/748#issuecomment-1792842452)_

Though there's not full consensus on this, I (@tsibley) think it would be very
valuable and prudent to adopt more of our cloud resources under the control of
Terraform going forward.  Long-term, the goal would be to have most resources
under source-controlled management.

The rule of thumb here would be to import existing resources into our
configuration as we need to make significant changes to them and to add new
resources straight away.  New resources are easier to add than existing
resources and adding them straight away means less future work and an initial
direction that's aligned with the long-term direction.
