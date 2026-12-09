resource "aws_acm_certificate" "certificate" {
  domain_name       = "*.londonappleadmins.org.uk"
  validation_method = "DNS"

  subject_alternative_names = ["londonappleadmins.org.uk"]

  lifecycle {
    create_before_destroy = true
  }
}

locals {
  certificate_validation = one([
    for option in aws_acm_certificate.certificate.domain_validation_options : option
    if option.domain_name == aws_acm_certificate.certificate.domain_name
  ])
}

resource "aws_route53_record" "cert_validation" {
  name    = local.certificate_validation.resource_record_name
  type    = local.certificate_validation.resource_record_type
  zone_id = aws_route53_zone.main.zone_id
  records = [local.certificate_validation.resource_record_value]
  ttl     = 60
}

resource "aws_acm_certificate_validation" "cert" {
  certificate_arn         = aws_acm_certificate.certificate.arn
  validation_record_fqdns = ["${aws_route53_record.cert_validation.fqdn}"]
}

