resource "aws_ebs_encryption_by_default" "vss" {
  enabled = var.ebs_encryption_enabled
}