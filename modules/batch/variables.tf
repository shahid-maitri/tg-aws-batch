variable "aws_region" {
    description = "AWS region"
    type=string
}

variable "environment" {
    description = "environemnt"
    type = string
}

variable "app" {
    description = "app name"
    type = string
}

variable "profile" {
    description = "profile"
    type = string
}

variable "vcpus" {
    description = "vcpus"
    type = string
    default = "1"
}

variable "memory" {
    description = "memory"
    type = string
    default = "2048"
}



variable "timeout" {
    description = "timeout"
    type = number
    default = 3600
}

variable "image_url" {
    description = "ECR image URL"
    type = string
}

variable "vpc_id" {
    description = "VPC ID for the batch compute environment"
    type        = string
}

variable "subnet_ids" {
    description = "Subnet IDs for the batch compute environment"
    type        = list(string)
}


variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default     = {}
}

variable "command" {
  description = "Command arguments passed to the container ENTRYPOINT"
  type        = list(string)
  default     = []
}