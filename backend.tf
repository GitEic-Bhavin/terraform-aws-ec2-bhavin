# terraform {
#   backend "remote" {
#     hostname     = "app.terraform.io"
#     organization = "Demo_HCP_Bhavin"
#     workspaces {
#       name = "Hcp_Tf_Project_Repo_workspace"
#     }
#   }
# }

terraform { 
  cloud { 
    
    organization = "Demo_HCP_Bhavin" 

    workspaces { 
      name = "Cli_Driven_WF_WS" 
    } 
  } 
}