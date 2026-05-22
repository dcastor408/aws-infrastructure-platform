variable "project_name"          { type = string }
variable "environment"           { type = string }
variable "asg_name"              { type = string }
variable "alb_arn_suffix"        { type = string }
variable "db_instance_id"        { type = string }
variable "scale_up_policy_arn"   { type = string }
variable "scale_down_policy_arn" { type = string }
variable "alert_email"           { type = string; default = "" }
variable "tags"                  { type = map(string); default = {} }
