# CardFlow

End-to-end data engineering project on GCP for a bank's card platform: batch, CDC and
streaming pipelines into a medallion lake and a star-schema warehouse, built with
Terraform, GitHub Actions and Workload Identity Federation.

## Repository layout

```
scripts/00_bootstrap.sh        one-time: enable APIs, create Terraform state bucket
terraform/modules/             reusable modules: storage, bigquery, iam, github_wif
terraform/envs/dev/            the dev environment that wires modules together
.github/workflows/             terraform-ci (PR plan) and terraform-cd (apply on merge)
.pre-commit-config.yaml        formatting and lint checks before each commit
```

## Step 2 - Foundation

### 2.1 One-time bootstrap (Cloud Shell)
```bash
bash scripts/00_bootstrap.sh <PROJECT_ID>
```

### 2.2 First apply by hand (creates the WIF pool that CI needs)
```bash
cd terraform/envs/dev
cp dev.tfvars.example dev.tfvars        # set project_id and github_repo
terraform init -backend-config="bucket=<PROJECT_ID>-tfstate"
terraform plan  -var-file=dev.tfvars
terraform apply -var-file=dev.tfvars
terraform output                         # note WIF_PROVIDER and CI_SA_EMAIL
```

### 2.3 Connect GitHub
Repo -> Settings -> Secrets and variables -> Actions -> **Variables**:

| Name | Value |
|---|---|
| `GCP_PROJECT_ID` | your project id |
| `WIF_PROVIDER` | `terraform output -raw WIF_PROVIDER` |
| `CI_SA_EMAIL` | `terraform output -raw CI_SA_EMAIL` |

Repo -> Settings -> Branches -> protect `main`: require a pull request and the
`terraform-ci / plan` check to pass.

### 2.4 From now on: the team workflow
```bash
git checkout -b feat/step-03-source-db
# ...change code / terraform...
git commit -m "feat: cloud sql source database"
git push -u origin feat/step-03-source-db
# open a PR -> CI posts the plan -> review -> merge -> CD applies
```

## End of each session (save credit)
Anything costly (Cloud SQL, Dataflow, Composer) gets its own module with an
`enabled` variable; set it to false and merge, or run `terraform destroy` in Cloud Shell.
