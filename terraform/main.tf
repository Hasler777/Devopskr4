resource "github_repository" "lab" {
  name         = "Devopskr4"
  description  = "Managed by Terraform"
  visibility   = "public"
  has_issues   = true
  has_wiki     = true
  has_projects = true
  lifecycle {
    prevent_destroy = true
  }
}

output "repository_url" {
  value = github_repository.lab.html_url
}
