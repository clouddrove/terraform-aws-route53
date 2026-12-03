output "id" {
  value       = module.route53.zone_id
  description = "The ID of the Hosted Zone."
}

output "dnssec_ds_record" {
  value       = module.route53.dnssec_ds_record
  description = "The DS record to publish at the parent zone or domain registrar."
}

output "tags" {
  value       = module.route53.tags
  description = "A mapping of tags to assign to the resource."
}
