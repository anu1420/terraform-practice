variable "db_username" {
  default = "admin"
}

variable "db_password" {
  type      = string
  sensitive = true
}

