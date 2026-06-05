output "web_sg_id" {
  value = module.security.web_sg_id
}

output "db_sg_id" {
  value = module.security.db_sg_id
}

output "instance_profile" {
  value = module.iam.instance_profile_name
}

output "ec2_public_ip" {
  value = module.ec2.public_ip
}