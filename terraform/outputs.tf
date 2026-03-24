output "pipeline_name" { value = module.codepipeline.pipeline_name }
output "codebuild_project_name" { value = module.codebuild.project_name }
output "artifact_bucket_name" { value = var.artifact_bucket_name }
