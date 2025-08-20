variable "env" {
  description = "The environment for the application (e.g., dev, staging, prod)" 
  type = string
  }

variable "bucket_name" {
  description = "The name of the S3 bucket for the infra"
  type = string
}

variable "instance_count" {
  description = "Number of EC2 instances to create"
  type        = number
  default     = 1
}

variable "instance_type" {
  description = "The type of EC2 instance to use"
  type        = string
  default     = "t2.micro"
}

variable "ec2_ami_id" {
  description = "The AMI ID to use for the EC2 instance"
  type        = string
}

variable "hash_key" {
  description = "Hash key for the application"
  type        = string
}

variable "owner" {
  default = "vivekmodh"
}
