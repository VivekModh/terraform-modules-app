# dev infrastructure

module "dev-infra" {
  source         = "./infra-app"
  env            = "dev"
  bucket_name    = "infra-app-bucket"
  instance_count = 1
  instance_type  = "t2.micro"
  ec2_ami_id     = "ami-0f918f7e67a3323f0"
  hash_key       = "StudentID"

}
# production infrastructure
module "prd-infra" {
  source         = "./infra-app"
  env            = "prd"
  bucket_name    = "infra-app-bucket"
  instance_count = 2
  instance_type  = "t2.micro"
  ec2_ami_id     = "ami-0f918f7e67a3323f0"
  hash_key       = "StudentID"

}

module "stg-infra" {
  source         = "./infra-app"
  env            = "stg"
  bucket_name    = "infra-app-bucket"
  instance_count = 1
  instance_type  = "t2.micro"
  ec2_ami_id     = "ami-0f918f7e67a3323f0"
  hash_key       = "StudentID"

}
