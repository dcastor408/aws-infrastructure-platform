variable "aws_region"   { type = string; default = "us-east-1" }
variable "project_name" { type = string; default = "aws-platform" }
variable "owner"        { type = string }
variable "cost_center"  { type = string; default = "engineering" }
variable "key_name"     { type = string }
variable "db_name"      { type = string; default = "appdb" }
variable "db_username"  { type = string; sensitive = true }
variable "db_password"  { type = string; sensitive = true }
variable "alert_email"  { type = string }
