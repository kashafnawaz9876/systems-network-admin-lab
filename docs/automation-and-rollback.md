# Lab 07 - Automation, Deployment, and Rollback Documentation 
## 1. Continuous Integration vs Continuous Deployment 
- Continuous Integration (CI) automatically checks out source files on push or pull request, validates files, builds the container image, and runs automated tests early to catch issues. 
## 2. Infrastructure Resources and Terraform State Considerations 
- Repository and workflow resources: GitHub repository kashafnawaz9876/systems-network-admin-lab, folders (app, docker, terraform, workflows, docs), .github/workflows/ci.yml, and GitHub Actions secret DEPLOY_TOKEN (kept masked and never printed in logs). 
- Terraform state considerations (Task 3 skipped): Terraform state files (terraform.tfstate) track provisioned resources and can contain sensitive metadata or secrets; they should be protected, excluded or stored safely in remote/encrypted state backends, and never exposed in public repositories. 
- Stage 1 (Checkout): Pulls the repository code using actions/checkout@v4. 
- Stage 2 (Validate): Confirms required files (README.md, docker/Dockerfile, app/test_check.sh) exist and lists directories. 
- Stage 3 (Secret Check): Verifies DEPLOY_TOKEN availability via environment variable without printing secret values to logs. 
- Stage 4 (Build and Test): Builds the Docker image (lab07-ci-app:latest) and runs the container test script. 
- Deployment process: Once CI checks pass on main, the validated build/image is promoted to the target environment and verified via logs and health checks. 
## 4. Rollback to a Known-Good Version 
- Check commit history with git log --oneline to identify the last known-good commit or release version. 
- Revert the faulty commit using git revert <bad-commit-hash> or redeploy the previous verified image/release version, then push to main so CI validates the restored state. 
