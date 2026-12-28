# Terraform AWS EBS Global Module

A Terraform module for managing the account level [Amazon EBS encryption by default](https://docs.aws.amazon.com/ebs/latest/userguide/encryption-by-default.html) setting, which forces every new EBS volume and snapshot copy to be encrypted without requiring callers to opt in per volume.

## Features

- **Encryption by Default**: Turns EBS encryption by default on or off for the account and region the provider is configured with.
- **Account Wide Guardrail**: Applies to all newly created volumes and snapshot copies, so no workload can accidentally provision unencrypted storage.
- **Single Toggle**: Exposes the behaviour through one boolean variable that defaults to enabled, making it safe to drop into a baseline stack.
- **Multi Region Friendly**: The setting is per region, so the module can be instantiated once per region using provider aliases.

---

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.0 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 6.0, < 7.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | >= 6.0, < 7.0 |

---

## Usage Examples

### Basic Example

Enable EBS encryption by default using the module default:

```hcl
module "ebs_global" {
  source = "git::https://github.com/virsas/terraform-aws-ebs-global.git?ref=v3.0"
}
```

### Advanced Example (Multiple Regions)

Because the setting is regional, instantiate the module once per region with provider aliases, and explicitly disable it where a legacy workload still needs unencrypted volumes:

```hcl
provider "aws" {
  alias  = "ireland"
  region = "eu-west-1"
}

provider "aws" {
  alias  = "frankfurt"
  region = "eu-central-1"
}

module "ebs_global_ireland" {
  source = "git::https://github.com/virsas/terraform-aws-ebs-global.git?ref=v3.0"

  providers = {
    aws = aws.ireland
  }

  ebs_encryption_enabled = true
}

module "ebs_global_frankfurt" {
  source = "git::https://github.com/virsas/terraform-aws-ebs-global.git?ref=v3.0"

  providers = {
    aws = aws.frankfurt
  }

  ebs_encryption_enabled = false
}
```

---

## Resources

| Name | Type |
|------|------|
| [aws_ebs_encryption_by_default.vss](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ebs_encryption_by_default) | resource |

---

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_ebs_encryption_enabled"></a> [ebs\_encryption\_enabled](#input\_ebs\_encryption\_enabled) | Whether EBS encryption by default is enabled for the account in the current region. | `bool` | `true` | no |

---

## Outputs

This module exposes no outputs.

---

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
