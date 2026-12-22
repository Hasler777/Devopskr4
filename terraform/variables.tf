variable "github_owner" {
  type    = string
  default = "Hasler777"
}

variable "collaborator_login" {
  type    = string
  default = ""
}

variable "webhook_url" {
  type      = string
  default   = ""
  sensitive = true
}

variable "enable_review" {
  type    = bool
  default = false
}

variable "enable_webhook" {
  type    = bool
  default = false
}

variable "webhook_active" {
  type    = bool
  default = false
}

variable "events" {
  type    = set(string)
  default = ["issues", "pull_request"]
}
