locals {
  # Load shared configs
  env_vars    = read_terragrunt_config(find_in_parent_folders("environment.hcl"))
  region_vars = read_terragrunt_config(find_in_parent_folders("region.hcl"))
  app_vars    = read_terragrunt_config(find_in_parent_folders("app.hcl"))

  # Extract values
  environment = local.env_vars.locals.environment
  aws_region  = local.region_vars.locals.aws_region
  profile     = local.env_vars.locals.profile
  app         = local.app_vars.locals.app_name
}

############################
# Module source
############################
terraform {
  source = "${dirname(find_in_parent_folders("root.hcl"))}/modules/batch"
}

############################
# Dependencies
############################

# VPC (required)
dependency "vpc" {
  config_path = "../../base-infra/vpc"

  mock_outputs = {
    vpc_id         = "vpc-00000000"
    public_subnets = ["subnet-00000000"]
  }

  mock_outputs_allowed_terraform_commands = ["validate", "plan"]
}

# Optional: ECR (recommended)
dependency "ecr" {
  config_path = "../../shared/ecr"

  mock_outputs = {
    repository_url = "000000000000.dkr.ecr.us-east-1.amazonaws.com/demo:latest"
  }

  mock_outputs_allowed_terraform_commands = ["validate", "plan"]
}

############################
# Inputs
############################
inputs = {
  # Common
  environment = local.environment
  aws_region  = local.aws_region
  profile     = local.profile
  app         = local.app

  # Networking
  vpc_id      = dependency.vpc.outputs.vpc_id
  subnet_ids  = dependency.vpc.outputs.public_subnets

  # Container
  image_url   = "${dependency.ecr.outputs.repository_url}:latest"

  # Compute config
  vcpus  = "1"
  memory = "2048"

  # Job config
  command = ["sample.txt"]  # override per env if needed

  # Timeout
  timeout = 3600

  # Tags
  tags = {
    Environment = local.environment
    App         = local.app
  }
}