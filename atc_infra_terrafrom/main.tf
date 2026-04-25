
resource "github_repository" "atc_terraform_project" {
  name        = "atc-terraform-system"
  visibility  = "public" 
  has_issues  = true
}

resource "github_team_membership" "invite_members" {
  team_id  = github_team.atc_terraform_devs.id
  username = "YoussefElkondakly"  
  role     = "maintainer"         
}


resource "github_team" "atc_terraform_devs" {
  name        = "atc-terraform-developers"
  description = "Software Engineering team for the ATC-terraform project"
  privacy     = "closed"
}

resource "github_branch_protection" "atc_main_protection" {
  repository_id = github_repository.atc_terraform_project.node_id
  pattern       = "main"

  enforce_admins = false

  required_pull_request_reviews {
    required_approving_review_count = 1
  }

  allows_deletions = false
}

resource "github_team_repository" "atc_team_access" {
  team_id    = github_team.atc_terraform_devs.id
  repository = github_repository.atc_terraform_project.name
  permission = "maintain"
}
