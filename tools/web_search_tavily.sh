#!/usr/bin/env bash
set -e

# @describe Perform a web search using Tavily API to get up-to-date information or additional context.
# Use this when you need current information or feel a search could provide a better answer.

# @option --query! The query to search for.

# @env TAVILY_API_KEY! The api key
# @env LLM_OUTPUT=/dev/stdout The output path The output path

main() {
    local payload
    payload="$(jq -n \
        --arg q "$argc_query" \
        --arg key "$TAVILY_API_KEY" \
        '{api_key: $key, query: $q, include_answer: true}')"
    curl -fsSL -X POST https://api.tavily.com/search \
        -H "content-type: application/json" \
        -d "$payload" | \
    jq -r '.answer' >> "$LLM_OUTPUT"
}

eval "$(argc --argc-eval "$0" "$@")"
