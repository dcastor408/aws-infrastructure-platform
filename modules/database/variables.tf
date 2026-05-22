variable "project_name"          { type = string }
variable "environment"           { type = string }
variable "vpc_id"                { type = string }
variable "db_subnet_group_name"  { type = string }
variable "ec2_security_group_id" { type = string }
variable "db_instance_class"     { type = string; default = "db.t3.micro" }
variable "allocated_storage"     { type = number; default = 20 }
variable "max_allocated_storage" { type = number; default = 100 }
variable "db_name"               { type = string }
variable "db_username"           { type = string; sensitive = true }
variable "db_password"           { type = string; sensitive = true }
variable "kms_key_arn"           { type = string }
variable "tags"                  { type = map(string); default = {} }
