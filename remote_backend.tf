data "terraform_remote_state" "vpc" {
  backend = "s3"

  config = {
    bucket = "demo-backend-001"
    key    = "prod.tfstate"
    region = "eu-west-2"
    use_lockfile = true
  }
}
