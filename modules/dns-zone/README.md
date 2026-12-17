# dns-zone

Creates a public Route 53 hosted zone.

## Usage

```hcl
module "zone" {
  source      = "../../modules/dns-zone"
  domain_name = "example.com"
}
```

After the first apply, copy `name_servers` into your registrar's NS settings.
If you registered the domain through Route 53, AWS already created a zone for you.
In that case, skip this module and look the zone up instead:

```hcl
data "aws_route53_zone" "this" {
  name = "example.com"
}
```

## Inputs

| Name | Type | Default | Description |
|------|------|---------|-------------|
| `domain_name` | `string` | n/a | Apex domain, lowercase, no trailing dot |
| `comment` | `string` | `"Managed by Terraform (infra-prototype)"` | Zone comment |
| `force_destroy` | `bool` | `false` | Delete all records on destroy |
| `tags` | `map(string)` | `{}` | Tags |

## Outputs

| Name | Description |
|------|-------------|
| `zone_id` | Hosted zone ID |
| `zone_name` | Zone domain name |
| `name_servers` | NS records to set at the registrar |

## Cost note

A hosted zone costs about $0.50/month, plus query charges. The charge applies even if the zone is idle.
