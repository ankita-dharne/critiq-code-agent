#!/bin/bash
set -euo pipefail

# This script starts the local ADK API server for the critiq-code agent.
# Run this script from the root directory of the project.

# The '.' argument tells the server to load the agents
# from the Python files in the current directory.
echo "--- Starting local API server for critiq-code ---"
echo "--- Access the API at http://localhost:8000 ---"
uvx --with python-dotenv --from google-adk==1.14.0 adk api_server .