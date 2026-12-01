data "aws_availability_zones" "azs" {
  state = "available"
}

module "myapp-vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 6.0"

  name = "myapp-vpc"
  cidr = "10.1.0.0/16"

  azs             = slice(data.aws_availability_zones.azs.names, 0, 3)
  private_subnets = ["10.1.1.0/24", "10.1.2.0/24", "10.1.3.0/24"]
  public_subnets  = ["10.1.101.0/24", "10.1.102.0/24", "10.1.103.0/24"]

  # Worker nodes in the private subnets reach the internet through one shared NAT gateway
  enable_nat_gateway   = true
  single_nat_gateway   = true
  enable_dns_hostnames = true

  # Let Kubernetes place internet-facing load balancers in public subnets
  # and internal load balancers in private subnets
  public_subnet_tags = {
    "kubernetes.io/role/elb" = 1
  }

  private_subnet_tags = {
    "kubernetes.io/role/internal-elb" = 1
  }

  tags = {
    environment = "development"
    application = "myapp"
  }
}
