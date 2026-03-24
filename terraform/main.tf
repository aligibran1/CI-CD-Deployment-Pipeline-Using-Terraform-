module "codepipeline" {
  source = "./modules/codepipeline"
  
  project_name              = var.project_name
  environment               = var.environment
  artifact_bucket_name      = var.artifact_bucket_name
  github_repo               = var.github_repo
  github_branch             = var.github_branch
  github_token              = var.github_token
}

module "codebuild" {
  source = "./modules/codebuild"
  
  project_name              = var.project_name
  environment               = var.environment
  build_environment         = var.build_environment
  build_compute_type        = var.build_compute_type
}

module "codedeploy" {
  source = "./modules/codedeploy"
  
  project_name              = var.project_name
  environment               = var.environment
}
