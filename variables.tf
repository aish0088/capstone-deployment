variable "region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "instance_type" {
  description = "EC2 instance size"
  type        = string
  default     = "t3.micro"
}

variable "admin_cidr" {
  description = "Your IP for SSH access, e.g. 203.0.113.5/32"
  type        = string
  default     = "0.0.0.0/0"
}

variable "alert_email" {
  description = "Email that receives alarm alerts"
  type        = string
  default     = "you@example.com"
}