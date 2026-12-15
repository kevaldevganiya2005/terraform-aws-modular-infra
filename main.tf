module "dev-infra" {
  source         = "./infra-app"
  env            = "dev"
  bucket_name    = "infra-bucket-2026"
  ami_id         = "ami-03db9d0d2480429f1"
  instance_type  = "t3.micro"
  instance_count = 1
}

module "prod-infra" {
  source         = "./infra-app"
  env            = "prod"
  bucket_name    = "infra-bucket-2026"
  ami_id         = "ami-03db9d0d2480429f1"
  instance_type  = "t3.micro"
  instance_count = 2
}

module "stg-infra" {
  source         = "./infra-app"
  env            = "stg"
  bucket_name    = "infra-bucket-2026"
  ami_id         = "ami-03db9d0d2480429f1"
  instance_type  = "t3.micro"
  instance_count = 1
}
