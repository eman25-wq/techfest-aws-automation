terraform {
  backend "s3" {
    bucket       = "techfest-tfstate-342186379284"
    key          = "techfest/terraform.tfstate"
    region       = "ap-southeast-2"
    encrypt      = true
    use_lockfile = true
  }
}
