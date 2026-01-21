#!/bin/bash
set -e

if [ -n "$JIRA_PERSONAL_TOKEN" ]; then
  AUTH_CONFIG="\"JIRA_PERSONAL_TOKEN\": \"${JIRA_PERSONAL_TOKEN}\""
elif [ -n "$JIRA_API_TOKEN" ] && [ -n "$JIRA_USERNAME" ]; then
  AUTH_CONFIG="\"JIRA_API_TOKEN\": \"${JIRA_API_TOKEN}\", \"JIRA_USERNAME\": \"${JIRA_USERNAME}\""
else
  AUTH_CONFIG=""
fi

cat <<EOF > /root/.cursor/mcp.json
{
  "mcpServers": {
    "jira": {
      "command": "uvx",
      "args": ["--python=3.12", "mcp-atlassian"],
      "env": {
        "JIRA_URL": "${JIRA_URL}",
        ${AUTH_CONFIG}
      }
    }
  }
}
EOF

agent mcp enable jira

exec /root/.local/bin/agent --model sonnet-4.5-thinking "$@"
