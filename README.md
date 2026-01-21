# Description

Cursor cli running in an isolated container.

# Setup

1. Obtain a cursor API key from: https://cursor.com/dashboard?tab=integrations

2. Obtain either your JIRA personal access token or API token.

3. Confiure these keys in ~/.config/cursorcli.env depending on if you have a personal access token or API token.

```
CURSOR_API_KEY=""
JIRA_URL=""
JIRA_API_TOKEN=""
JIRA_USERNAME=""
```
Or

```
CURSOR_API_KEY=""
JIRA_URL=""
JIRA_PERSONAL_TOKEN=""
```

4. Run build.sh to create the container and run.sh to launch cursor.
