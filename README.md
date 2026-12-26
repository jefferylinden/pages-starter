# First Light

Open docs/index.html in a browser to preview. Edit its HTML and CSS directly.

## First deployment

Install GitHub CLI and run `gh auth login` for github.com. Choose HTTPS and authenticate Git when prompted. Check the active account with `gh auth status`.

In VS Code choose Terminal → Run Task → Publish pages-starter publicly on GitHub Pages.
Alternatively run `bash publish.sh`. This creates a public repository under the active account, pushes committed main history and sets Pages to serve /docs. The printed URL may take several minutes to go live.

## Updates

Commit changes under docs and push main. GitHub Pages publishes automatically.
Check the repository Actions tab for build results.
