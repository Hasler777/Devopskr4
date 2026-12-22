resource "github_branch_protection" "main" {
  count          = var.enable_review ? 1 : 0
  repository_id  = github_repository.lab.node_id
  pattern        = "main"
  enforce_admins = true
  required_pull_request_reviews {
    required_approving_review_count = 1
    dismiss_stale_reviews           = true
  }
}

resource "github_repository_collaborator" "reviewer" {
  count      = var.enable_review ? 1 : 0
  repository = github_repository.lab.name
  username   = var.collaborator_login
  permission = "push"
  lifecycle {
    precondition {
      condition     = trimspace(var.collaborator_login) != ""
      error_message = "Set collaborator_login first."
    }
  }
}

resource "github_repository_webhook" "events" {
  count      = var.enable_webhook ? 1 : 0
  repository = github_repository.lab.name
  active     = var.webhook_active
  events     = var.events
  configuration {
    url          = var.webhook_url
    content_type = "json"
    insecure_ssl = false
  }
  lifecycle {
    precondition {
      condition     = startswith(var.webhook_url, "https://")
      error_message = "Specify the authorized HTTPS endpoint."
    }
  }
}
