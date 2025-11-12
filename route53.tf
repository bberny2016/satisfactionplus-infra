data "aws_route53_zone" "primary" {
  zone_id = "youur_zone_ID"
}

resource "aws_route53_record" "cdn_alias" {
  zone_id = data.aws_route53_zone.primary.zone_id
  name    = var.domain_name
  type    = "A"
  lifecycle {
    create_before_destroy = true
    ignore_changes        = [records]
  }

  alias {
    name                   = aws_cloudfront_distribution.cdn.domain_name
    zone_id                = aws_cloudfront_distribution.cdn.hosted_zone_id
    evaluate_target_health = false
  }
}