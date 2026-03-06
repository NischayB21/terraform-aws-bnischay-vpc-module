output "vpc-id" {
  value = module.vpc.vpc-id
}

output "public_subnet-id" {
  value = module.vpc.public_subnet-id
}

output "private_subnet-id" {
  value = module.vpc.private_subnet-id
}
