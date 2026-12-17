# Local paths keep the edit/plan loop fast while developing the modules.
# To consume a released version instead (how another team would use them):
#
#   source = "git::https://github.com/<you>/infra-prototype.git//modules/static-site?ref=v0.1.0"

module "zone" {
  source = "../../modules/dns-zone"

  domain_name   = var.domain_name
  force_destroy = true
}

module "site" {
  source = "../../modules/static-site"

  domain_name   = var.domain_name
  zone_id       = module.zone.zone_id
  force_destroy = true
}

data "aws_vpc" "default" {
  count   = var.enable_database ? 1 : 0
  default = true
}

data "aws_subnets" "default" {
  count = var.enable_database ? 1 : 0

  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default[0].id]
  }
}

module "database" {
  source = "../../modules/rds-postgres"
  count  = var.enable_database ? 1 : 0

  identifier          = "${var.environment}-site-db"
  vpc_id              = data.aws_vpc.default[0].id
  subnet_ids          = data.aws_subnets.default[0].ids
  db_name             = "site"
  allowed_cidr_blocks = var.db_allowed_cidr_blocks

  deletion_protection = false
  skip_final_snapshot = true
  apply_immediately   = true
}
