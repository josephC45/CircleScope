# CircleScope
PowerShell module for authorized CircleCI API v3 security reviews. It enumerates user and organization details, projects, runs, workflows, jobs, and artifacts available to a token.
> Use this module only with a CircleCI account and projects you own or are explicitly authorized to assess.

## Capabilities
The module includes functions for retrieving:
- CircleCI user and organization information
- Projects within a specified organization
- Runs for a specified project
- Workflows for a specified run
- Jobs in a workflow
- Details and artifacts for a specified job
- Project environment-variable **names or metadata**

## Functions

| Function | Purpose |
|---|---|
| `Invoke_CircleCIRequest` | Makes requests to the CircleCI API |
| `Get-CircleCIUserInfo` | Retrieves information about the authenticated user |
| `Get-CircleCIOrgInfo` | Retrieves information about an organization |
| `Get-ProjectsWithinSpecificOrg` | Lists projects in a specified organization |
| `Get-RunsForSpecificProject` | Retrieves runs for a specified project |
| `Get-WorkflowsForSpecificRun` | Retrieves workflows for a specified run |
| `Get-AllJobsInWorkflow` | Lists jobs in a workflow |
| `Get-DetailsForSpecificJob` | Retrieves details for a specified job |
| `Get-ArtifactsForSpecificJob` | Lists artifacts associated with a job |
| `Get-ProjectSpecificEnvVariables` | Retrieves environment-variable information for a project |

## Requirements
- PowerShell
- A CircleCI API token authorized for the account and resources you intend to review
Keep it out of source control, command history, screenshots, logs, and error output. Revoke it when it is no longer needed.

## Import
After cloning the repository, import the module from its `.psm1` file:
```powershell
Import-Module ./path/to/YourModule.psm1
