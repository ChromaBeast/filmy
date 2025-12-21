---
description: Create a GitHub release using the version from pubspec.yaml
---
// turbo-all

## Steps

1. Read the version from `pubspec.yaml`:
   ```powershell
   $version = (Get-Content pubspec.yaml | Select-String -Pattern "^version:" | ForEach-Object { $_ -replace "version:\s*", "" -replace "\+.*", "" }).Trim()
   Write-Host "Version: v$version"
   ```

2. Build the release APK:
   ```powershell
   flutter build apk --release
   ```

3. Stage and commit any pending changes (if any):
   ```powershell
   git add .
   git commit -m "chore: Release v$version" --allow-empty
   ```

4. Create a git tag using the version from pubspec.yaml:
   ```powershell
   git tag "v$version"
   ```

5. Push the commit and tag to GitHub:
   ```powershell
   git push origin master --tags
   ```

6. Create a GitHub release:
   ```powershell
   gh release create "v$version" --title "Release v$version" --notes "Release v$version of Filmy app"
   ```

7. Upload the APK to the release (use full absolute path):
   ```powershell
   gh release upload "v$version" "$PWD\build\app\outputs\flutter-apk\app-release.apk"
   ```

## Notes
- Ensure `gh` CLI is installed and authenticated
- Update the version in `pubspec.yaml` BEFORE running this workflow
- The APK will be attached to the release automatically

