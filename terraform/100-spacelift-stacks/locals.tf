locals {
  context_attachments = [
    data.spacelift_context.git.context_id
  ]

  policy_attachments = [
    data.spacelift_policy.cko-project-root-and-label-tracking.policy_id,
    data.spacelift_policy.task_run.policy_id,
    data.spacelift_policy.slack.policy_id,
    data.spacelift_policy.terraform_plan.policy_id,
    data.spacelift_policy.readonly_access.policy_id
  ]

  terraform_workspace_config = {
    "staging" = {
      "github_action_deploy" = true,
      "autodeploy"           = true,
      "policy_attachments"   = [],
      "context_attachments"  = []
    },
    "prod" = {
      "github_action_deploy" = false,
      "autodeploy"           = true,
      "policy_attachments"   = [],
      "context_attachments"  = []
    }
  }
}
