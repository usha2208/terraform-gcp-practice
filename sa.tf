

module "service_accounts" {
  source  = "terraform-google-modules/service-accounts/google"
  version = "~> 5.1"

  project_id = var.project_id

  names = [
    "terraform-github-actions"
  ]

  project_roles = [
    "${var.project_id}=>roles/storage.admin"
  ]
}
