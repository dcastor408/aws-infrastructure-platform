output "alb_dns_name" {
  value = aws_lb.main.dns_name
}

output "alb_arn" {
  value = aws_lb.main.arn
}

output "asg_name" {
  value = aws_autoscaling_group.main.name
}

output "ec2_security_group_id" {
  value = aws_security_group.ec2.id
}

output "alb_security_group_id" {
  value = aws_security_group.alb.id
}

output "scale_up_policy_arn" {
  value = aws_autoscaling_policy.scale_up.arn
}

output "scale_down_policy_arn" {
  value = aws_autoscaling_policy.scale_down.arn
}
