# Changelog

All notable changes to the modules in this repo are tracked here.
Versions follow [Semantic Versioning](https://semver.org/):

- **MAJOR**: breaking change to a module interface (renamed/removed variable or output, resource address change that forces replacement)
- **MINOR**: new optional variable, new output, new capability with a backward-compatible default
- **PATCH**: bug fix or docs change with no interface change

Tag releases as `vX.Y.Z` so consumers can pin with `?ref=vX.Y.Z`.

## [Unreleased]

Tag `v0.1.0` once the example has been applied and works end to end.

### Added
- `modules/dns-zone`: Route 53 public hosted zone.
- `modules/static-site`: S3 static website bucket with public-read policy and Route 53 alias record.
- `modules/rds-postgres`: private RDS PostgreSQL instance with subnet group, security group, and Secrets Manager-managed master password.
- `examples/personal-site`: root module composing the three modules.
- Reusable GitHub Actions workflow for `terraform fmt` / `validate`.
