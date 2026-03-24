# CI/CD Deployment Pipeline on AWS

A complete continuous integration and continuous deployment pipeline using CodePipeline, CodeBuild, and CodeDeploy integrated with GitHub.

## Architecture Overview

```
Developer Push Code
  ↓
GitHub Repository
  ↓
AWS CodePipeline (Trigger)
  ↓
CodeBuild (Build & Test)
  ↓
Artifact Store (S3)
  ↓
CodeDeploy (Deploy)
  ↓
EC2 Auto Scaling Group / ECS
  ↓
Application Running
```

## Key Features

### Automated Pipeline
- Triggers on GitHub push
- Automatic build and test
- Continuous deployment
- Zero-downtime deployments

### Build & Test
- CodeBuild compiles code
- Runs unit tests
- Creates deployable artifacts
- Generates reports

### Deployment Options
- EC2 Auto Scaling Group
- ECS (container) deployment
- On-premises servers (if configured)
- Blue-green deployments

### Monitoring & Rollback
- CloudWatch logs
- Pipeline execution history
- Automatic rollback on failure
- Manual approval gates (optional)

## Prerequisites

1. **GitHub Account** with personal access token
2. **AWS Account** with IAM permissions
3. **Terraform** >= 1.0
4. **Git** installed locally

## Deployment Instructions

### Step 1: Generate GitHub Token
```bash
# Go to GitHub Settings > Developer settings > Personal access tokens
# Create token with: repo, admin:repo_hook scope
# Copy token (you'll need it)
```

### Step 2: Prepare Variables
```bash
cd project-5-cicd-pipeline/terraform
cp terraform.tfvars.example terraform.tfvars

# Edit terraform.tfvars
nano terraform.tfvars

# Update:
# - github_repo = "https://github.com/your-username/your-repo.git"
# - github_branch = "main"  
# - github_token = "ghp_xxxxxxxxxxxxxxxxxxxx"
# - artifact_bucket_name = "unique-name"
```

### Step 3: Deploy
```bash
terraform init
terraform plan
terraform apply
```

## Pipeline Stages

### Stage 1: Source
- GitHub repository
- Triggers on push to specified branch
- Pulls latest code

### Stage 2: Build
- CodeBuild runs buildspec.yml
- Installs dependencies
- Runs tests
- Creates artifact

**buildspec.yml example:**
```yaml
version: 0.2

phases:
  install:
    runtime-versions:
      python: 3.11
  pre_build:
    commands:
      - pip install -r requirements.txt
  build:
    commands:
      - pytest
      - python setup.py build
  post_build:
    commands:
      - echo Build completed

artifacts:
  files:
    - '**/*'
```

### Stage 3: Deploy
- Uploads artifact to S3
- CodeDeploy pulls artifact
- Deploys to target servers
- Starts application

**appspec.yml example:**
```yaml
version: 0.0
os: linux

files:
  - source: /
    destination: /var/www/app

hooks:
  BeforeInstall:
    - location: scripts/stop.sh
  ApplicationStart:
    - location: scripts/start.sh
```

## Cost Estimation

Monthly costs (approximate):
- **CodePipeline:** $1.00 per active pipeline
- **CodeBuild:** $0.005 per minute (1,000 min/month = $5)
- **CodeDeploy:** Free for EC2/On-premises
- **S3 Artifacts:** ~$0.50
- **Total:** ~$10-20/month

## Monitoring

### Pipeline Execution
```bash
# View pipeline executions
aws codepipeline get-pipeline-state --name cicd-pipeline

# View stage details
aws codepipeline get-pipeline --name cicd-pipeline
```

### Build Logs
```bash
aws logs tail /aws/codebuild/project-name --follow
```

### Deployment Logs
```bash
aws logs tail /aws/codedeploy/project-name --follow
```

## Next Steps

1. **Add Approval Gate:** Manual approval before production
2. **Add Testing:** Unit tests, integration tests, load tests
3. **Add Notifications:** SNS for pipeline status
4. **Add Artifacts:** Publish Docker images to ECR
5. **Add Rollback:** Automatic rollback on health check failure

---

**Version:** 1.0  
**AWS Services:** CodePipeline, CodeBuild, CodeDeploy  
**Integration:** GitHub, EC2, ECS, S3  
**Deployment Strategy:** Continuous Deployment
