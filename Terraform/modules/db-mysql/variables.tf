variable "db_identifier" {
  type        = string
}

variable "db_name" {
  type        = string
}

variable "db_username" {
  type        = string
}

variable "db_password" {
  type        = string
  sensitive   = true
}

variable "storage" {
  type = number
}

variable "security_group_id" {
  type        = string
}

variable "subnet_id" {
  type        = list(string)
}