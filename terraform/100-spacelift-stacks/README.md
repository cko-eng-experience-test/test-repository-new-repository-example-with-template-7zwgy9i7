# 100-Spacelift-Stacks

The __100-Spacelift-Stacks__ component defines the spacelift stacks used to create all the other components in this repo.

The stack that creates these stacks (i.e. that monitors for changes in this dir) is defined in https://github.com/cko-core-platform/spacelift.io/blob/master/stacks.tf

For an explanation of the IAC component structure for this repo, see [Infrastructure Overview](https://https://portal.ckotech.co/docs/default/System/github/infrastructure/infrastructure-overview/).

## Components

The spacelift stacks component is responsible for managing the spacelift stacks that manage the other components for GitHub. The typical pattern is to have a component dir (e.g. `300-data`).

<!-- BEGINNING OF PRE-COMMIT-TERRAFORM DOCS HOOK -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.8.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_spacelift"></a> [spacelift](#provider\_spacelift) | n/a |

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_spacelift_stacks"></a> [spacelift\_stacks](#module\_spacelift\_stacks) | spacelift.io/cko-core-terraform/stack/spacelift | 6.6.1 |

## Resources

| Name | Type |
|------|------|
| spacelift_context.git | data source |
| spacelift_policy.cko-project-root-and-label-tracking | data source |
| spacelift_policy.readonly_access | data source |
| spacelift_policy.slack | data source |
| spacelift_policy.task_run | data source |
| spacelift_policy.terraform_plan | data source |
| spacelift_worker_pool.cko-core-platform | data source |
| spacelift_worker_pools.worker-pools | data source |

## Inputs

No inputs.

## Outputs

No outputs.
<!-- END OF PRE-COMMIT-TERRAFORM DOCS HOOK -->
