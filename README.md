# Template IAC
## Table of Contents

## Description

Template for creating IAC based repositories in core-platform GitHub organisation. This repo should have everything you need to start an iac project. You just need to clone it and then make some changes e.g delete the folders you don't need. Rework some stuff and you can create your new awesome iac project provided that you follow our new [IAC standards](https://checkout.atlassian.net/wiki/spaces/CA/pages/6404178263/IAC+Standard).

## Structure
- This repository follows the latest [IAC standards](https://checkout.atlassian.net/wiki/spaces/CA/pages/6404178263/IAC+Standard). Please make yourself familiar with them.
- The `.github/workflows` folder has the github actions workflows configured for this repo.
- The `.spacelift` folder has `config.yml` file that configures spacelift.
- The `terraform` folder holds other folders that define what folder should contain what IAC code.
- Folder named `_globals` should hold tfvar files named by environment with `global.tfvar` being applicable to all. Having variables defined in a standard place makes configuring the stack that much easier.
- The folder `100-spacelift-stacks` should contain all the non-admin spacelift stacks responsible for creating your other resources.
- The folder `200-secrets` should have your OpenTofu code for secrets manager.
- The folder `300-data` should have your OpenTofu code for your data resources like DynamoDB, S3, KMS, RDS etc.
- The folder `400-app` should have your OpenTofu code related to your app like ECS cluster, ECR, and task definitions and associated IAM roles.
- The folder `500-monitoring` should have your OpenTofu code related to your monitoring resources like Datadog dashboards + monitors.
- Add docs related to AWS accounts, links to architectural review documentation or architectural decision record here.

- `600-anythingElse` create new folders as needed. The folders already in the repo are following the new IAC standards. They are recommendation and you can add more or delete the ones you don't need.

## Usage

1. Use the GitHub UI to create a new repository using this template in the core-platform organisation.

2. Clone the new repository to your local machine.

3. Run rename.sh to rename the repository to the name you want and populate default tags

4. Decide which components you want to use and delete the others, remember to update [main.tf](terraform\100-spacelift-stacks\main.tf)
5. Make changes to the `Structure` section as needed. Don't forget to add information and links related to AWS accounts, links to architectural review documentation or architectural decision record in it as well.

## Contributing
To contribute please create a PR.

## Links
The links to your spacelift stack should be added here.