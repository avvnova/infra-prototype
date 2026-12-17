# personal-site (example)

Root module that composes `dns-zone`, `static-site`, and (optionally) `rds-postgres`. It plays the role of a team that consumes the modules.

## Run it

```bash
cp terraform.tfvars.example terraform.tfvars   # set domain_name
terraform init
terraform plan -out tfplan
terraform apply tfplan

# point your registrar at the output name_servers, then:
mkdir -p public && echo '<h1>hello</h1>' > public/index.html
aws s3 sync ./public "s3://$(terraform output -raw bucket_name)" --delete
```

Test before DNS propagates:

```bash
curl "http://$(terraform output -raw website_endpoint)"
```

## Turn on the database

Set `enable_database = true` in `terraform.tfvars` and re-apply. This uses the account's default VPC, which is fine for a sandbox but not for anything real. A real setup would use a dedicated VPC with private subnets, which would be a natural fourth module.

## Tear down

```bash
terraform destroy
```

`force_destroy`, `deletion_protection = false`, and `skip_final_snapshot = true` are set here on purpose so the sandbox can be destroyed cleanly. Don't copy those settings into anything long-lived.
