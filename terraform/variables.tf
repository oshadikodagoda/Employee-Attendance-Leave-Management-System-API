variable "region" {
  description = "AWS region (ap-south-1 = Mumbai, closest to Sri Lanka)"
  type        = string
  default     = "ap-south-1"
}

variable "instance_type" {
  description = "EC2 size. t3.small is Free-plan eligible and has enough memory for MySQL + Node"
  type        = string
  default     = "t3.small"
}

variable "public_key" {
  description = "SSH public key Jenkins uses to log in (passed in by the pipeline)"
  type        = string
}
