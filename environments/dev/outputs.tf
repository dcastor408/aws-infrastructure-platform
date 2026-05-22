output "alb_dns_name" {
  description = "URL of the Application Load Balancer"
  value       = "http://${module.compute.alb_dns_name}"
}

output "vpc_id" {
  value = module.networking.vpc_id
}

output "assets_bucket" {
  value = module.storage.assets_bucket_name
}

output "cloudwatch_dashboard" {
  value = "https://console.aws.amazon.com/cloudwatch/home#dashboards:name=${module.monitoring.dashboard_name}"
}
