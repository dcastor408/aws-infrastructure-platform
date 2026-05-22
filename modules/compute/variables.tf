variable "project_name"         { type = string }
variable "environment"          { type = string }
variable "vpc_id"               { type = string }
variable "vpc_cidr"             { type = string }
variable "public_subnet_ids"    { type = list(string) }
variable "private_subnet_ids"   { type = list(string) }
variable "ami_id"               { type = string }
variable "instance_type"        { type = string; default = "t3.micro" }
variable "key_name"             { type = string }
variable "asg_min_size"         { type = number; default = 2 }
variable "asg_max_size"         { type = number; default = 6 }
variable "asg_desired_capacity" { type = number; default = 2 }
variable "health_check_path"    { type = string; default = "/" }
variable "logs_bucket"          { type = string }
variable "tags"                 { type = map(string); default = {} }
