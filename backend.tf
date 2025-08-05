terraform {
  backend "s3" {
    bucket = "demo-backend-001"
    key    = "prod.tfstate"
    region = "eu-west-2"
    use_lockfile = true
  }
}
