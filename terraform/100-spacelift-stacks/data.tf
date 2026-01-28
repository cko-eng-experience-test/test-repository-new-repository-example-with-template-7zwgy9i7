################################
## Spacelift Contexts
################################

data "spacelift_context" "git" {
  context_id = "git"
}

################################
## Spacelift Worker Pools
################################

data "spacelift_worker_pools" "worker-pools" {
}

data "spacelift_worker_pool" "cko-core-platform" {
  worker_pool_id = data.spacelift_worker_pools.worker-pools.worker_pools[0].worker_pool_id
}

################################
## Spacelift Worker Policies
################################

data "spacelift_policy" "cko-project-root-and-label-tracking" {
  policy_id = "cko-project-root-and-label-tracking"
}

data "spacelift_policy" "task_run" {
  policy_id = "task_run"
}

data "spacelift_policy" "slack" {
  policy_id = "slack"
}

data "spacelift_policy" "terraform_plan" {
  policy_id = "terraform_plan"
}

data "spacelift_policy" "readonly_access" {
  policy_id = "readonly_access"
}
