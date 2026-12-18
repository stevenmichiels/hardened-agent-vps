variable "hcloud_token" {
  type      = string
  sensitive = true
}

variable "server_name" { type = string }
variable "firewall_name" {
  type        = string
  default     = null
  description = "Optional Hetzner firewall name. Defaults to <server_name>-fw."
}
variable "image" { type = string }
variable "server_type" { type = string }
variable "location" { type = string }

variable "ssh_key_names" {
  type        = list(string)
  description = "Names of SSH keys as shown in Hetzner Cloud Console."
}

variable "ssh_source_ips" {
  type        = list(string)
  description = "Allowed source IP ranges for SSH to port 22 (bootstrap /32)."
}

variable "allow_http" {
  type        = bool
  default     = false
  description = "Expose TCP/80 at the Hetzner firewall."
}

variable "allow_https" {
  type        = bool
  default     = false
  description = "Expose TCP/443 at the Hetzner firewall."
}

variable "backups" {
  type        = bool
  default     = false
  description = "Enable Hetzner's daily server backups, billed on top of the server price."
}

variable "keep_disk" {
  type        = bool
  default     = false
  description = "Keep the disk size when server_type changes, so that the server can go back to a smaller type."
}

variable "delete_protection" {
  type        = bool
  default     = false
  description = "Block deleting and rebuilding the server in the Hetzner Console and API. Terraform lifts this lock itself; see protect_override.tf.example."
}
