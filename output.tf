output "vpc_id" {
  description = "The ID of the ShopNaija VPC"
  value       = module.shopnaija_vpc.vpc_id
}

output "vpc_cidr_block" {
  description = "The CIDR block of the VPC"
  value       = module.shopnaija_vpc.vpc_cidr_block
}

output "public_subnet_ids" {
  description = "IDs of public subnets (Load Balancer + Bastion Host tier)"
  value       = module.shopnaija_vpc.public_subnets
}

output "public_subnet_cidrs" {
  description = "CIDR blocks of public subnets"
  value       = module.shopnaija_vpc.public_subnets_cidr_blocks
}

output "private_subnet_ids" {
  description = "IDs of all private subnets (App + DB tiers)"
  value       = module.shopnaija_vpc.private_subnets
}

output "private_subnet_cidrs" {
  description = "CIDR blocks of all private subnets"
  value       = module.shopnaija_vpc.private_subnets_cidr_blocks
}

output "internet_gateway_id" {
  description = "ID of the Internet Gateway"
  value       = module.shopnaija_vpc.igw_id
}

output "nat_gateway_ids" {
  description = "ID(s) of the NAT Gateway(s)"
  value       = module.shopnaija_vpc.natgw_ids
}

output "nat_public_ips" {
  description = "Public Elastic IP(s) assigned to NAT Gateway(s)"
  value       = module.shopnaija_vpc.nat_public_ips
}

output "public_route_table_ids" {
  description = "IDs of public route tables (route: 0.0.0.0/0 → IGW)"
  value       = module.shopnaija_vpc.public_route_table_ids
}

output "private_route_table_ids" {
  description = "IDs of private route tables (route: 0.0.0.0/0 → NAT GW)"
  value       = module.shopnaija_vpc.private_route_table_ids
}

output "availability_zones" {
  description = "Availability zones used"
  value       = module.shopnaija_vpc.azs
}