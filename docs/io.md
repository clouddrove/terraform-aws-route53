## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| comment | A comment for the hosted zone. Defaults to 'Managed by Terraform'. | `string` | `""` | no |
| delegation\_set\_id | The ID of the reusable delegation set whose NS records you want to assign to the hosted zone. Conflicts with vpc as delegation sets can only be used for public zones. | `string` | `""` | no |
| dnssec\_enabled | Whether to enable DNSSEC signing for the public hosted zone. Supply a Route 53 compatible KMS key ARN and coordinate the DS record with the parent zone or registrar. Warning: setting this to false or destroying the zone while a DS record is still published at the parent zone or registrar will cause SERVFAIL for validating resolvers; remove the DS record first and wait out its TTL. | `bool` | `false` | no |
| dnssec\_key\_name | Name for the Route 53 DNSSEC key-signing key (3-128 characters; letters, digits, and underscores only). Defaults to the module label ID with hyphens replaced by underscores. | `string` | `""` | no |
| dnssec\_kms\_key\_arn | ARN of the customer managed KMS key used by the Route 53 DNSSEC key-signing key. The KMS key must be in us-east-1, use asymmetric ECC\_NIST\_P256 (SIGN\_VERIFY), and have a key policy allowing dnssec-route53.amazonaws.com. | `string` | `""` | no |
| domain\_name | This is the name of the resource. | `string` | n/a | yes |
| enabled | Flag to control the Route53 and related resources creation. | `bool` | `true` | no |
| environment | Environment (e.g. `prod`, `dev`, `staging`). | `string` | `""` | no |
| force\_destroy | Whether to destroy all records (possibly managed outside of Terraform) in the zone when destroying the zone. | `bool` | `true` | no |
| label\_order | Label order, e.g. `name`,`application`. | `list(any)` | `[]` | no |
| managedby | ManagedBy, eg 'CloudDrove' or 'AnmolNagpal'. | `string` | `"anmol@clouddrove.com"` | no |
| name | Name  (e.g. `app` or `cluster`). | `string` | `""` | no |
| private\_enabled | Whether to create private Route53 zone. | `bool` | `false` | no |
| public\_enabled | Whether to create public Route53 zone. | `bool` | `false` | no |
| record\_enabled | Whether to create Route53 record set. | `bool` | `false` | no |
| records | List of objects of DNS records. Geoproximity and CIDR routing records require `set_identifier`, and geoproximity records must specify exactly one of `aws_region`, `coordinates`, or `local_zone_group`. | `any` | `[]` | no |
| records\_jsonencoded | List of map of DNS records (stored as jsonencoded string, for terragrunt) | `string` | `null` | no |
| repository | Terraform current module repo | `string` | `"https://github.com/clouddrove/terraform-aws-route53"` | no |
| secondary\_vpc\_id | The VPC to associate with the private hosted zone. | `string` | `""` | no |
| vpc\_association\_enabled | Whether to create Route53 vpc association. | `bool` | `false` | no |
| vpc\_id | VPC ID. | `string` | `""` | no |
| zone\_id | Route53 Zone ID. | `string` | `""` | no |

## Outputs

| Name | Description |
|------|-------------|
| dnssec\_ds\_record | The DS record to publish in the parent zone or at the domain registrar to establish the DNSSEC chain of trust. Null when DNSSEC signing is disabled. |
| tags | A mapping of tags to assign to the resource. |
| zone\_id | The Hosted Zone ID. This can be referenced by zone records. |
