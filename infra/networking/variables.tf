variable "location" {
  type    = string
  default = "polandcentral"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "alert_email" {
  type        = string
  description = "Email address for Azure Monitor Action Group notifications"
  default     = "alerts@example.com"
}
