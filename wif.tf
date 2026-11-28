
resource "google_iam_workload_identity_pool" "github_pool" {
  project                   = var.project_id
  workload_identity_pool_id = "github-actions-pool"
  display_name              = "GitHub Actions Pool"
}

resource "google_iam_workload_identity_pool_provider" "github_provider" {
  project                            = var.project_id
  workload_identity_pool_id          = google_iam_workload_identity_pool.github_pool.workload_identity_pool_id
  workload_identity_pool_provider_id = "github-provider"
  display_name                       = "GitHub OIDC Provider"

  attribute_mapping = {
    "google.subject"       = "assertion.sub"
    "attribute.repository" = "assertion.repository"
  }

  attribute_condition = "assertion.repository == \"usha2208/terraform-gcp-practice\""

  oidc {
    issuer_uri = "https://token.actions.githubusercontent.com"
  }
}


data "google_project" "current" {
  project_id = var.project_id
}

resource "google_service_account_iam_member" "github_wif_access" {
  service_account_id = "projects/${var.project_id}/serviceAccounts/terraform-github-actions@${var.project_id}.iam.gserviceaccount.com"

  role = "roles/iam.workloadIdentityUser"

  member = "principalSet://iam.googleapis.com/projects/${data.google_project.current.number}/locations/global/workloadIdentityPools/${google_iam_workload_identity_pool.github_pool.workload_identity_pool_id}/attribute.repository/usha2208/terraform-gcp-practice"

  depends_on = [module.service_accounts]
}
