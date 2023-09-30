# Contributing to GitTestProjekt

First off, thank you for considering contributing to GitTestProjekt! It's people like you that make GitTestProjekt such a great tool.

## Where do I go from here?

If you've noticed a bug or have a feature request, make one! It's generally best if you get confirmation of your bug or approval for your feature request this way before starting to code.

## Fork & create a branch

If this is something you think you can fix, then fork GitTestProjekt and create a branch with a descriptive name.

## Implement your fix or feature

At this point, you're ready to make your changes! Feel free to ask for help; everyone is a beginner at first.

## Make a Pull Request

At this point, you should switch back to your master branch and make sure it's up to date with GitTestProjekt's master branch:

```bash
git remote add upstream https://github.com/noackjona-hash/GitTestProjekt.git
git fetch upstream
git rebase upstream/master
```

Then update your feature branch from your local copy of master, and push it!

```bash
git checkout feature/branch-name
git rebase master
git push --set-upstream origin feature/branch-name
```

Finally, go to GitHub and make a Pull Request :D
