# London Apple Admins infrastructure

This repository manages the site’s CloudFront distribution, S3 buckets, DNS,
certificate, and redirect Lambda. Use the Terraform version in `.terraform-version`.
The state lives in `s3://grahamgilbert-terraform/laasite/terraform_state` with S3
lockfile support. Keep copies of state and plans out of Git.

GitHub Actions validates pull requests. It plans and applies on `master` when
Terraform files or the redirect source change, and can also run on demand from
`master`. It assumes the AWS role specified by `TERRAFORM_AWS_ROLE_ARN` via GitHub
OIDC. The role's [trust and permissions](github-actions/) restrict access to this
repository’s `master` branch, this stack’s state, and the existing site resources.
It can update CloudFront and read the other resources during planning. Changes to
other AWS resources require granting the corresponding scoped write permissions.
