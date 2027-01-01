#!/bin/bash

# Configuration
GITHUB_TOKEN="your_personal_access_token"
OWNER="repo_owner_or_org"
REPO="repo_name"

# Fetch and parse collaborators
curl -s -H "Accept: application/vnd.github+json" \
     -H "Authorization: Bearer $GITHUB_TOKEN" \
     -H "X-GitHub-Api-Version: 2022-11-28" \
     "https://github.com" | \
     jq -r '.[] | "\(.login) - Role: \(.role_name)"'
