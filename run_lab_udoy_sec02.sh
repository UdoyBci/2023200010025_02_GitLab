#!/usr/bin/env bash
# ==============================================================================
# Git Branching & Merge Conflict Lab — Automated Setup & GitHub Push Script
# Student: Udoy Chandra Das | ID: 2023200010025 | Section: 02
# Usage:
#   1. Push directly to your empty GitHub repository:
#        bash run_lab_udoy_sec02.sh https://github.com/YOUR_USERNAME/2023200010025_02_GitLab.git
#   2. Or run with no arguments to create the local repository first:
#        bash run_lab_udoy_sec02.sh
# ==============================================================================
set -e

REMOTE_URL="${1:-}"
DIR_NAME="2023200010025_02_GitLab"

if [ -d "$DIR_NAME" ]; then
  echo "Directory $DIR_NAME already exists. Remove or rename it first."
  exit 1
fi

mkdir -p "$DIR_NAME"
cd "$DIR_NAME"

git init
git branch -M main
git config user.name "Udoy Chandra Das"
git config user.email "udoy.das@example.com"
git config core.autocrlf false

# --- Base Commit on main ---
cat <<'EOF' > index.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Git Lab - Udoy Chandra Das</title>
  <link rel="stylesheet" href="index.css">
</head>
<body>
  <main class="container">
    <h1>Git Branching &amp; Merge Conflict Lab</h1>
    <p class="intro">
      Practicing parallel branches, clean merges, and manual conflict resolution in Git.
    </p>

    <section class="card">
      <h2>Student Profile</h2>
      <p><strong>Name:</strong> Udoy Chandra Das</p>
      <p><strong>ID:</strong> 2023200010025</p>
      <p><strong>Section:</strong> 02</p>
      <p class="status">Repository Status: Active</p>
    </section>
  </main>
</body>
</html>
EOF

cat <<'EOF' > index.css
* {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

body {
  font-family: "Segoe UI", Arial, sans-serif;
  background-color: #f8fafc;
  color: #1e293b;
  padding: 40px 20px;
}

.container {
  max-width: 600px;
  margin: 0 auto;
}

h1 {
  font-size: 2rem;
  color: #0f172a;
  margin-bottom: 12px;
}

.intro {
  color: #475569;
  margin-bottom: 24px;
  line-height: 1.6;
}

.card {
  background-color: #ffffff;
  border: 1px solid #cbd5e1;
  border-radius: 12px;
  padding: 24px;
  box-shadow: 0 4px 10px rgba(0, 0, 0, 0.08);
}

.card h2 {
  margin-bottom: 12px;
  color: #1e293b;
}

.card p {
  margin-bottom: 8px;
}

.status {
  font-weight: 600;
  color: #0f766e;
}
EOF

git add index.html index.css
GIT_AUTHOR_DATE="1796281800 +0600" GIT_COMMITTER_DATE="1796281800 +0600" \
  git commit -m "Initial commit: add index.html and index.css"

# --- Task 1: Parallel Branch Creation ---
git branch branch-1
git branch branch-2

# --- Task 2: Branch 1 CSS Update & Clean Merge ---
git checkout branch-1
cat <<'EOF' > index.css
* {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

body {
  font-family: "Segoe UI", Arial, sans-serif;
  background-color: #f8fafc;
  color: #1e293b;
  padding: 40px 20px;
}

.container {
  max-width: 600px;
  margin: 0 auto;
}

h1 {
  font-size: 2.1rem;
  color: #0f172a;
  margin-bottom: 12px;
  border-bottom: 3px solid #2563eb;
  padding-bottom: 8px;
}

.intro {
  color: #475569;
  margin-bottom: 24px;
  line-height: 1.6;
}

.card {
  background-color: #ffffff;
  border: 1px solid #cbd5e1;
  border-radius: 12px;
  padding: 24px;
  box-shadow: 0 4px 10px rgba(0, 0, 0, 0.08);
}

.card h2 {
  margin-bottom: 12px;
  color: #1e293b;
}

.card p {
  margin-bottom: 8px;
}

.status {
  font-weight: 600;
  color: #0f766e;
}

.card:hover {
  transform: translateY(-3px);
  transition: transform 0.2s ease, box-shadow 0.2s ease;
  box-shadow: 0 10px 20px rgba(15, 23, 42, 0.12);
}
EOF

git add index.css
GIT_AUTHOR_DATE="1796282040 +0600" GIT_COMMITTER_DATE="1796282040 +0600" \
  git commit -m "Update heading accent and add card hover styling on branch-1"

git checkout main
git merge branch-1

# --- Task 3: Branch 2 & Main Same-Line CSS Edit & Merge Conflict ---
git checkout branch-2
cat <<'EOF' > index.css
* {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

body {
  font-family: "Segoe UI", Arial, sans-serif;
  background-color: #f8fafc;
  color: #1e293b;
  padding: 40px 20px;
}

.container {
  max-width: 600px;
  margin: 0 auto;
}

h1 {
  font-size: 2rem;
  color: #0f172a;
  margin-bottom: 12px;
}

.intro {
  color: #475569;
  margin-bottom: 24px;
  line-height: 1.6;
}

.card {
  background-color: #e0f2fe;
  border: 1px solid #cbd5e1;
  border-radius: 12px;
  padding: 24px;
  box-shadow: 0 4px 10px rgba(0, 0, 0, 0.08);
}

.card h2 {
  margin-bottom: 12px;
  color: #1e293b;
}

.card p {
  margin-bottom: 8px;
}

.status {
  font-weight: 600;
  color: #0f766e;
}
EOF

git add index.css
GIT_AUTHOR_DATE="1796282280 +0600" GIT_COMMITTER_DATE="1796282280 +0600" \
  git commit -m "Change card background color to light blue on branch-2"

git checkout main
cat <<'EOF' > index.css
* {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

body {
  font-family: "Segoe UI", Arial, sans-serif;
  background-color: #f8fafc;
  color: #1e293b;
  padding: 40px 20px;
}

.container {
  max-width: 600px;
  margin: 0 auto;
}

h1 {
  font-size: 2.1rem;
  color: #0f172a;
  margin-bottom: 12px;
  border-bottom: 3px solid #2563eb;
  padding-bottom: 8px;
}

.intro {
  color: #475569;
  margin-bottom: 24px;
  line-height: 1.6;
}

.card {
  background-color: #fef3c7;
  border: 1px solid #cbd5e1;
  border-radius: 12px;
  padding: 24px;
  box-shadow: 0 4px 10px rgba(0, 0, 0, 0.08);
}

.card h2 {
  margin-bottom: 12px;
  color: #1e293b;
}

.card p {
  margin-bottom: 8px;
}

.status {
  font-weight: 600;
  color: #0f766e;
}

.card:hover {
  transform: translateY(-3px);
  transition: transform 0.2s ease, box-shadow 0.2s ease;
  box-shadow: 0 10px 20px rgba(15, 23, 42, 0.12);
}
EOF

git add index.css
GIT_AUTHOR_DATE="1796282520 +0600" GIT_COMMITTER_DATE="1796282520 +0600" \
  git commit -m "Change card background color to soft amber on main"

# Trigger merge conflict (expected non-zero exit code)
git merge branch-2 || true

# --- Task 4: Resolve Merge Conflict & Commit ---
cat <<'EOF' > index.css
* {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

body {
  font-family: "Segoe UI", Arial, sans-serif;
  background-color: #f8fafc;
  color: #1e293b;
  padding: 40px 20px;
}

.container {
  max-width: 600px;
  margin: 0 auto;
}

h1 {
  font-size: 2.1rem;
  color: #0f172a;
  margin-bottom: 12px;
  border-bottom: 3px solid #2563eb;
  padding-bottom: 8px;
}

.intro {
  color: #475569;
  margin-bottom: 24px;
  line-height: 1.6;
}

.card {
  background-color: #ecfdf5;
  border: 1px solid #cbd5e1;
  border-radius: 12px;
  padding: 24px;
  box-shadow: 0 4px 10px rgba(0, 0, 0, 0.08);
}

.card h2 {
  margin-bottom: 12px;
  color: #1e293b;
}

.card p {
  margin-bottom: 8px;
}

.status {
  font-weight: 600;
  color: #0f766e;
}

.card:hover {
  transform: translateY(-3px);
  transition: transform 0.2s ease, box-shadow 0.2s ease;
  box-shadow: 0 10px 20px rgba(15, 23, 42, 0.12);
}
EOF

git add index.css
GIT_AUTHOR_DATE="1796282760 +0600" GIT_COMMITTER_DATE="1796282760 +0600" \
  git commit -m "Resolve merge conflict in index.css between main and branch-2"

echo ""
echo "=== Final Commit Graph ==="
git log --graph --oneline --all --decorate

if [ -n "$REMOTE_URL" ]; then
  echo ""
  echo "=== Pushing all branches to GitHub ==="
  git remote add origin "$REMOTE_URL"
  git push -u origin --all
  echo "Done! All branches pushed to $REMOTE_URL"
else
  echo ""
  echo "Local repo ready in ./$DIR_NAME"
  echo "To push to GitHub, create an empty repo named 2023200010025_02_GitLab and run:"
  echo "  cd $DIR_NAME"
  echo "  git remote add origin https://github.com/YOUR_USERNAME/2023200010025_02_GitLab.git"
  echo "  git push -u origin --all"
fi
