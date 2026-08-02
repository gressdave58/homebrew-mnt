# dg
# homebrew-mnt

Homebrew tap for [MNT](https://github.com/gressdave58/mnt).

## Publish the tap

Create a GitHub repository named `homebrew-mnt`, then push this directory:

```bash
git add Formula README.md
git commit -m "Add MNT Homebrew tap formula"
git branch -M main
git remote add origin git@github.com:gressdave58/homebrew-mnt.git
git push -u origin main
```

The MNT repository must publish a matching `v0.1.0` tag. Update the formula
URL and version for each release.

## Install

```bash
brew tap gressdave58/mnt
brew install mnt
brew services start mnt
```

## Test locally

```bash
brew install --build-from-source ./Formula/mnt.rb
```
