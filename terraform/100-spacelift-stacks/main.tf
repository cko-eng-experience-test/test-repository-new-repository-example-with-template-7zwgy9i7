module "spacelift_stacks" {
  source  = "spacelift.io/cko-core-terraform/stack/spacelift"
  version = "6.6.1"

  repository                 = "example"
  branches                   = ["main"]
  terraform_version          = "1.8.0"
  terraform_workflow_tool    = "OPEN_TOFU"
  worker_pool_id             = data.spacelift_worker_pool.cko-core-platform.id
  administrative             = false
  autodeploy                 = false
  autoretry                  = false
  local_preview              = true
  drift_detection_enabled    = true
  drift_detection_schedule   = ["0 1 * * *"]
  terraform_workspace_config = local.terraform_workspace_config
  labels                     = ["folder:Admin", "cko", "git-trigger:terraform/_globals"]

  context_attachments = local.context_attachments
  policy_attachments  = local.policy_attachments

  project_roots = [
    "/terraform/200-secrets",
    "/terraform/300-data",
    "/terraform/400-app",
    "/terraform/500-monitoring"
  ]

  project_root_label_mapping = {
    "/terraform/200-secrets"    = ["folder:Example/Spacelift/200-secrets", "component:secrets"]
    "/terraform/300-data"       = ["folder:Example/Spacelift/300-data", "component:data"]
    "/terraform/400-app"        = ["folder:Example/Spacelift/400-app", "component:app"]
    "/terraform/500-monitoring" = ["folder:Example/Spacelift/500-monitoring", "component:monitoring"]
  }

  environment_variables = {
    "GLOBAL_DEFAULT_VARS"   = "../_globals/defaults.tfvars"
    "GLOBAL_WORKSPACE_VARS" = "../_globals/$${SPACELIFT_WORKSPACE}.tfvars"
    "STACK_DEFAULT_VARS"    = "./tfvars/defaults.tfvars"
    "STACK_WORKSPACE_VARS"  = "./tfvars/$${SPACELIFT_WORKSPACE}.tfvars"
  }
}