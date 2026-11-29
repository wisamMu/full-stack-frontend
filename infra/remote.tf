# My AWS account ID (used to build bucket names)
data "aws_caller_identity" "current" {}

# Read the backend's outputs (api_url) from its state file
data "terraform_remote_state" "backend" {
  backend = "s3"
  config = {
    bucket = "fullstack-tfstate-${data.aws_caller_identity.current.account_id}"
    key    = "fullstack/backend.tfstate"
    region = "us-east-1"
  }
}
