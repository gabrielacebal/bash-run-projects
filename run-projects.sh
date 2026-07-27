#!/usr/bin/env bash

# ---------- CONFIGURATION ----------
# List of projects using absolute or relative paths

# Add the projects directory path.
# Always use forward slashes (/):
path="/c/Claro/"

# Add the projects you want to run.
# Only specify the project name:
projects=(
  #"${path}cob-host-mf"
  #"${path}cob-navbar-mf"
  "${path}cob-common-mf"
  "${path}cob-store-mf"
  #"${path}cob-spe-payments-mf"
  "${path}cob-search-ticket-mf"
  #"${path}cob-anul-ticket-mf"
  #"${path}cob-tabs-recaudations-mf"
)

# true = run npm install before npm start
# false = run npm start only
INSTALL_DEPS=false

# ---------- LOGIC ----------

for project in "${projects[@]}"; do
  if [ ! -d "$project" ]; then
    echo "⚠️  Path does not exist: $project"
    continue
  fi

  echo
  echo "📁 Project: $project"
  cd "$project" || continue

  if [ "$INSTALL_DEPS" = true ]; then
    echo "📦 Running npm install..."
    npm install
  fi

  echo "▶️ Running npm start..."
  npm start &   # & runs the process in the background so the script can continue with the next project
done

echo
echo "🔥 All npm start commands have been launched."
wait   # Waits for all background processes to finish