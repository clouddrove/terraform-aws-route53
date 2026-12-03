##-----------------------------------------------------------------------------
## Locals declration to determine count of public subnet, private subnet, and nat gateway.
##-----------------------------------------------------------------------------
variable "name" {
  type        = string
  default     = ""
  description = "Name  (e.g. `app` or `cluster`)."
}

variable "environment" {
  type        = string
  default     = ""
  description = "Environment (e.g. `prod`, `dev`, `staging`)."
}

variable "repository" {
  type        = string
  default     = ""
  description = "Terraform current module repo"
}

variable "label_order" {
  type        = list(any)
  default     = []
  description = "Label order, e.g. `name`,`application`."
}

variable "managedby" {
  type        = string
  default     = ""
  description = "ManagedBy, eg 'CloudDrove' or 'AnmolNagpal'."
}

variable "tags" {
  type        = map(any)
  default     = {}
  description = "Additional tags (e.g. map(`BusinessUnit`,`XYZ`)."
}

##-----------------------------------------------------------------------------
## Terraform Route53 module variables.
##-----------------------------------------------------------------------------

variable "enabled" {
  type        = bool
  default     = true
  description = "Flag to control the Route53 and related resources creation."
}

variable "record_enabled" {
  type        = bool
  default     = false
  description = "Whether to create Route53 record set."
}

variable "private_enabled" {
  type        = bool
  default     = false
  description = "Whether to create private Route53 zone."
}

variable "public_enabled" {
  type        = bool
  default     = false
  description = "Whether to create public Route53 zone."
}

variable "records" {
  description = "List of objects of DNS records. Geoproximity and CIDR routing records require `set_identifier`, and geoproximity records must specify exactly one of `aws_region`, `coordinates`, or `local_zone_group`."
  type        = any
  default     = []
}

variable "records_jsonencoded" {
  description = "List of map of DNS records (stored as jsonencoded string, for terragrunt)"
  type        = string
  default     = null
}

variable "domain_name" {
  type        = string
  description = "This is the name of the resource."
}

variable "comment" {
  type        = string
  default     = ""
  description = "A comment for the hosted zone. Defaults to 'Managed by Terraform'."
}

variable "force_destroy" {
  type        = bool
  default     = true
  description = "Whether to destroy all records (possibly managed outside of Terraform) in the zone when destroying the zone."
}

variable "dnssec_enabled" {
  type        = bool
  default     = false
  description = "Whether to enable DNSSEC signing for the public hosted zone. Supply a Route 53 compatible KMS key ARN and coordinate the DS record with the parent zone or registrar. Warning: setting this to false or destroying the zone while a DS record is still published at the parent zone or registrar will cause SERVFAIL for validating resolvers; remove the DS record first and wait out its TTL."

  validation {
    condition     = !var.dnssec_enabled || (!var.private_enabled && (var.public_enabled || var.zone_id != ""))
    error_message = "dnssec_enabled requires a public hosted zone created by this module or a public zone_id, and cannot be used with private_enabled."
  }
}

variable "dnssec_kms_key_arn" {
  type        = string
  default     = ""
  description = "ARN of the customer managed KMS key used by the Route 53 DNSSEC key-signing key. The KMS key must be in us-east-1, use asymmetric ECC_NIST_P256 (SIGN_VERIFY), and have a key policy allowing dnssec-route53.amazonaws.com."

  validation {
    condition     = !var.dnssec_enabled || can(regex("^arn:aws[a-z-]*:kms:us-east-1:\\d{12}:key/", var.dnssec_kms_key_arn))
    error_message = "dnssec_kms_key_arn must be a valid KMS key ARN in us-east-1 when dnssec_enabled is true."
  }
}

variable "dnssec_key_name" {
  type        = string
  default     = ""
  description = "Name for the Route 53 DNSSEC key-signing key (3-128 characters; letters, digits, and underscores only). Defaults to the module label ID with hyphens replaced by underscores."

  validation {
    condition     = var.dnssec_key_name == null || var.dnssec_key_name == "" || can(regex("^[A-Za-z0-9_]{3,128}$", var.dnssec_key_name))
    error_message = "dnssec_key_name must be 3-128 characters and contain only letters, digits, and underscores."
  }
}

variable "delegation_set_id" {
  type        = string
  default     = ""
  description = "The ID of the reusable delegation set whose NS records you want to assign to the hosted zone. Conflicts with vpc as delegation sets can only be used for public zones."
}

variable "vpc_id" {
  type        = string
  default     = ""
  description = "VPC ID."
}

variable "vpc_association_enabled" {
  type        = bool
  default     = false
  description = "Whether to create Route53 vpc association."
}

variable "secondary_vpc_id" {
  type        = string
  default     = ""
  description = "The VPC to associate with the private hosted zone."
}

variable "zone_id" {
  type        = string
  default     = ""
  description = "Route53 Zone ID."
}
