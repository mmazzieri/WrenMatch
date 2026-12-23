#!/bin/sh
# Makes the Xcode project from project.yml under a brand (docs/mobile.md, "Another brand"):
#   ./generate.sh [brand.properties]
# The brand is WrenMatch's own unless a file is given here or in WRENMATCH_BRAND; a relative path
# starts from this folder. Needs XcodeGen (brew install xcodegen).
set -eu
cd "$(dirname "$0")"
file="${1:-${WRENMATCH_BRAND:-}}"
[ -n "$file" ] || file=../brand/wrenmatch/brand.properties
wrong() { echo "Brand file $file: $1" >&2; exit 1; }
[ -f "$file" ] || wrong "there is no such file"

appName="" applicationId="" bundleId="" serviceUrl="" icons=""
while IFS= read -r line || [ -n "$line" ]; do
  line="$(printf '%s' "$line" | tr -d '\r')"
  case "$line" in "" | "#"* | "!"*) continue ;; *=*) ;; *) wrong "not a key=value line: $line" ;; esac
  key="$(printf '%s' "${line%%=*}" | sed 's/^[[:space:]]*//; s/[[:space:]]*$//')"
  value="$(printf '%s' "${line#*=}" | sed 's/^[[:space:]]*//; s/[[:space:]]*$//')"
  case "$key" in
    appName) appName="$value" ;;
    applicationId) applicationId="$value" ;;
    bundleId) bundleId="$value" ;;
    serviceUrl) serviceUrl="$value" ;;
    icons) icons="$value" ;;
    *) wrong "unknown key $key; the keys are appName, applicationId, bundleId, icons, serviceUrl" ;;
  esac
done < "$file"

[ -n "$appName" ] || wrong "appName is missing"
[ -n "$icons" ] || wrong "icons is missing"
BRAND_BUNDLE_ID="${bundleId:-$applicationId}"
printf '%s' "$BRAND_BUNDLE_ID" | grep -Eqx '[A-Za-z][A-Za-z0-9-]*(\.[A-Za-z0-9-]+)+' ||
  wrong "'$BRAND_BUNDLE_ID' is not an iOS bundle identifier, like org.example.app: set bundleId"
[ -z "$serviceUrl" ] || printf '%s' "$serviceUrl" | grep -Eqx 'https://[^/@?#[:space:]]+([/?#][^[:space:]]*)?' ||
  wrong "serviceUrl must be empty or an https:// address with a host"
icon="$(dirname "$file")/$icons/ios-1024.png"
[ -f "$icon" ] || wrong "icons: there is no $icon"

# Only the icon is taken from the brand, so its folder cannot bring in other resources.
assets=build/brand/Brand.xcassets
rm -rf build/brand
mkdir -p "$assets/AppIcon.appiconset"
cp "$icon" "$assets/AppIcon.appiconset/icon-1024.png"
printf '{ "info" : { "author" : "xcode", "version" : 1 } }\n' > "$assets/Contents.json"
cat > "$assets/AppIcon.appiconset/Contents.json" <<'JSON'
{
  "images" : [
    { "filename" : "icon-1024.png", "idiom" : "universal", "platform" : "ios", "size" : "1024x1024" }
  ],
  "info" : { "author" : "xcode", "version" : 1 }
}
JSON

export BRAND_BUNDLE_ID
xcodegen generate
# Written here and not in project.yml, so that any character of the name is kept as it is.
plutil -replace CFBundleDisplayName -string "$appName" WrenMatch/Info.plist
plutil -replace ServiceURL -string "$serviceUrl" WrenMatch/Info.plist
