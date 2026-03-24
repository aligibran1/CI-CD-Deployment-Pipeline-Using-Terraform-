variable "aws_region" { type = string; default = "us-east-1" }
variable "project_name" { type = string; default = "cicd-pipeline" }
variable "environment" { type = string; default = "prod" }
variable "github_repo" { description = "GitHub repository URL" ; type = string }
variable "github_branch" { type = string; default = "main" }
variable "github_token" { description = "GitHub personal access token"; type = string; sensitive = true }
variable "artifact_bucket_name" { description = "S3 bucket for artifacts"; type = string }
variable "build_environment" { type = string; default = "UBUNTU_7_2_0_IMAGE_4_0_X86_64_SSD" }
variable "build_compute_type" { type = string; default = "BUILD_GENERAL1_SMALL" }
