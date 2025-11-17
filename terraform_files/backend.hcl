bucket         = "your-terraform-state-bucket-name"
key            = "prod/terraform.tfstate"
region         = "eu-west-1"
encrypt        = true
dynamodb_table = "your-terraform-state-lock-table"