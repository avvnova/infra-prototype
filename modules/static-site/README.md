# static-site

Hosts a static website from an S3 bucket and points a Route 53 alias record at it.

## Usage

```hcl
module "site" {
  source      = "../../modules/static-site"
  domain_name = "example.com"
  zone_id     = module.zone.zone_id
}
```

Then upload content:

```bash
aws s3 sync ./public "s3://$(terraform output -raw bucket_name)" --delete
```

## Inputs

| Name | Type | Default | Description |
|------|------|---------|-------------|
| `domain_name` | `string` | n/a | Site domain; also the bucket name |
| `zone_id` | `string` | n/a | Hosted zone for the alias record |
| `index_document` | `string` | `"index.html"` | Directory index object |
| `error_document` | `string` | `"404.html"` | Error object |
| `enable_versioning` | `bool` | `true` | S3 object versioning |
| `force_destroy` | `bool` | `false` | Allow destroying a non-empty bucket |
| `tags` | `map(string)` | `{}` | Tags |

## Outputs

| Name | Description |
|------|-------------|
| `bucket_name` | Bucket to sync site files into |
| `bucket_arn` | Bucket ARN |
| `website_endpoint` | Raw S3 website endpoint |
| `url` | `http://<domain_name>` |

## Design notes

- **Bucket name equals domain.** An S3 website alias record only resolves if the bucket name matches the hostname exactly. This is also why bucket names must be globally unique. If someone else owns `example.com` as a bucket name, this approach won't work for that domain.
- **Public read is granted only by the bucket policy.** ACLs stay disabled (`BucketOwnerEnforced`), which is the current AWS recommendation.
- **HTTP only.** S3 website endpoints do not support HTTPS. The usual upgrade path is below.

## Upgrade ideas (future minor/major versions)

- Put CloudFront with an ACM certificate (issued in `us-east-1`) in front of the bucket for HTTPS. Make the bucket private and grant access through Origin Access Control. Removing the public website endpoint changes the interface, so ship it as a **major** version bump.
- Add a `www` redirect bucket. This adds an optional variable, so it's a **minor** version bump.
