function Invoke-CircleCIRequest {
  param (
    [Parameter(Mandatory)]
    [string]$CircleToken,
    [Parameter(Mandatory)]
    [string]$CircleCIUri
  )

  $headers = @{
    Authorization = "Bearer $CircleToken"
  }

  Invoke-RestMethod -Uri $CircleCIUri -Headers $headers -ErrorAction Stop | ConvertTo-Json

}

function Get-CircleCIUserInfo {
  param (
    [Parameter(Mandatory)]
    [string]$CircleToken
  )

  $uri = "https://circleci.com/api/v3/users?filter[user_id]=me"
  Invoke-CircleCIRequest -CircleToken $CircleToken -CircleCIUri $uri
}

function Get-CircleCIOrgInfo {
  param (
    [Parameter(Mandatory)]
    [string]$CircleToken
  )

  $uri = "https://circleci.com/api/v3/orgs"
  Invoke-CircleCIRequest -CircleToken $CircleToken -CircleCIUri $uri
}

function Get-ProjectsWithinSpecificOrg {
  param (
    [Parameter(Mandatory)]
    [string]$CircleToken,
    [Parameter(Mandatory)]
    [string]$OrgId
  )

  $uri = "https://circleci.com/api/v3/projects?filter[org_id]=$OrgId"
  Invoke-CircleCIRequest -CircleToken $CircleToken -CircleCIUri $uri
}

function Get-RunsForSpecificProject {
  param (
    [Parameter(Mandatory)]
    [string]$CircleToken,
    [Parameter(Mandatory)]
    [string]$ProjectId
  )

  $uri = "https://circleci.com/api/v3/runs?filter[project_id]=$ProjectId&page[limit]=5"
  Invoke-CircleCIRequest -CircleToken $CircleToken -CircleCIUri $uri
}

function Get-WorkflowsForSpecificRun {
  param (
    [Parameter(Mandatory)]
    [string]$CircleToken,
    [Parameter(Mandatory)]
    [string]$RunId
  )

  $uri = "https://circleci.com/api/v3/workflows?filter[run_id]=$RunId"
  Invoke-CircleCIRequest -CircleToken $CircleToken -CircleCIUri $uri
}

function Get-AllJobsInWorkflow {
  param (
    [Parameter(Mandatory)]
    [string]$CircleToken,
    [Parameter(Mandatory)]
    [string]$WorkflowId
  )

  $uri = "https://circleci.com/api/v3/jobs?filter[workflow_id]=$WorkflowId"
  Invoke-CircleCIRequest -CircleToken $CircleToken -CircleCIUri $uri
}

function Get-DetailsForSpecificJob {
  param (
    [Parameter(Mandatory)]
    [string]$CircleToken,
    [Parameter(Mandatory)]
    [string]$JobId
  )

  $uri = "https://circleci.com/api/v3/jobs/$JobId"
  Invoke-CircleCIRequest -CircleToken $CircleToken -CircleCIUri $uri
}

function Get-ArtifactsForSpecificJob {
  param (
    [Parameter(Mandatory)]
    [string]$CircleToken,
    [Parameter(Mandatory)]
    [string]$JobId
  )

  $uri = "https://circleci.com/api/v3/jobs/$JobId/artifacts"
  try {
    Invoke-CircleCIRequest -CircleToken $CircleToken -CircleCIUri $uri
  }
  catch {
    $statusCode = [int]$_.Exception.Response.StatusCode
    if($statusCode -eq 404) {
      Write-Host "Either there are no artifacts or you don't have necessary permissions."
    }
    else {
      Write-Host "Request failed: $($_.Exception.Message)"
    }
  }
}

function Get-ProjectSpecificEnvVariables {
  param (
    [Parameter(Mandatory)]
    [string]$CircleToken,
    [Parameter(Mandatory)]
    [string]$ProjectId
  )

  $uri = "https://circleci.com/api/v3/projects/$ProjectId/environment-variables"
  try {
    Invoke-CircleCIRequest -CircleToken $CircleToken -CircleCIUri $uri
  }
  catch {
    $statusCode = [int]$_.Exception.Response.StatusCode
    if($statusCode -eq 404) {
      Write-Host "Either there are no env vars or you don't have necessary permissions."
    }
    else {
      Write-Host "Request failed: $($_.Exception.Message)"
    }
  }
}

Export-ModuleMember -Function @(
  'Invoke_CircleCIRequest',
  'Get-CircleCIUserInfo',
  'Get-CircleCIOrgInfo',
  'Get-ProjectsWithinSpecificOrg',
  'Get-RunsForSpecificProject',
  'Get-WorkflowsForSpecificRun',
  'Get-AllJobsInWorkflow',
  'Get-DetailsForSpecificJob',
  'Get-ArtifactsForSpecificJob',
  'Get-ProjectSpecificEnvVariables'
)
