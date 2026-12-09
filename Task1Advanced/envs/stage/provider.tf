terraform {
  required_version = ">= 1.5.6"

  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = "0.142.0"
    }
  }

  backend "s3" {
    key    = "envs/stage/terraform.tfstate"
    region = "us-east-1"

    force_path_style            = true
    skip_credentials_validation = true
    skip_metadata_api_check     = true
    skip_region_validation      = true
    skip_requesting_account_id  = true
  }
}
