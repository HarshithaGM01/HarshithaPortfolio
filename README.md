# Harshitha GM Portfolio

ASP.NET Core source for Harshitha GM's portfolio, with a static export for free hosting on GitHub Pages.

## Export the GitHub Pages site

Run:

```powershell
.\scripts\Export-GitHubPages.ps1
```

The generated static site is written to `docs/`.

## Publish with GitHub Pages

1. Push this repository to GitHub.
2. Open the repository's **Settings > Pages**.
3. Under **Build and deployment**, select **Deploy from a branch**.
4. Select the `main` branch and `/docs` folder, then save.

The project site will be available at:

```text
https://HarshithaGM01.github.io/REPOSITORY-NAME/
```

Run the export script and commit `docs/` whenever the Razor pages or static assets change.
