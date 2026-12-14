ServiceHub Source Control Record

1. Repository Management
git clone - Copies a remote repository to a local computer.
git status - Checks the current repository state.
git add - Stages changes for a commit.
git commit - Saves changes in Git history.
git push - Uploads commits to GitHub.
git pull - Retrieves and integrates remote changes.

2. Branch Management

git branch - Lists local branches.
git switch -c branch-name - Creates abd switches to a new branch.
git merge branch-name - Merges another branch into the current branch.

3. Pull Requests and Merge Conflicts

A Pull Request was created to propose merging feature changes into the main branch.

A controlled merge conflict was created by modifying the same README section on two separate branches. the conflicting content was reviewed and manually combined before completing the merge.

4. Restoring a Previous Version

The command used to restore a previous version of afile was:

git restore --source=Head~1 -- docs/restored-practice.md

The restored file was then staged, commited and pushed to GitHub.

5. Why the Main Branch Should Remain Stable

The main branch should contai reiable and reviews project changes.

Devlopers should use separate branches to develop features, fix errors and test changes. Pull Requests allow changes to be reviewed before merging into the main branch.

This reduces the risk of unfinished or incorrect work affecting the main project.