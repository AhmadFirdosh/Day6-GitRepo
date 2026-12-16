terraform{
    backend "s3"{
        bucket = "terraform-backendtf-mfa-s3"
        key = "terraform.tfstate"
        encrypt = true
        use_lockfile = true
        region = "us-east-1"
    }
}