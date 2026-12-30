#!/usr/bin/env bash
set -euo pipefail

# Writes the cask of Presswork and the formula of typst-pw for a release. Without a tag, it takes
# the newest release. A prerelease counts, because Presswork is before 1.0.

if [[ $# -gt 1 ]]
then
  echo "Usage: update.sh [TAG]" >&2
  exit 2
fi

root="$(cd "$(dirname "$0")" && pwd)"
repository="getpresswork/presswork"
tag="${1:-}"
if [[ -z "${tag}" ]]
then
  # After 1.0, a prerelease no longer counts. The packages for macOS come later than the others, so
  # a release counts only when it has them.
  tag="$(gh api "repos/${repository}/releases?per_page=100" --jq '
    [.[] | select((.draft | not) and (.tag_name | test("^v[0-9]"))
      and ([.assets[].name | select(test("apple-darwin[.]dmg$"))] | length) == 2)]
    | (map(select(.prerelease | not)) + .)[0].tag_name // empty')"
fi
if [[ ! "${tag}" =~ ^v[0-9]+\.[0-9]+\.[0-9]+(-[a-z]+\.[0-9]+)?$ ]]
then
  echo "'${tag}' is not the tag of a release." >&2
  exit 1
fi
version="${tag#v}"

work="$(mktemp -d)"
trap 'rm -rf "${work}"' EXIT
gh api "repos/${repository}/releases/tags/${tag}" --jq '.assets[] | "\(.id) \(.name)"' >"${work}/assets"
sums="$(awk '$2 == "SHA256SUMS" { print $1 }' "${work}/assets")"
gh api -H 'Accept: application/octet-stream' "repos/${repository}/releases/assets/${sums}" >"${work}/sums"

digest()
{
  local value
  value="$(awk -v name="$1" '$2 == name || $2 == "*" name { print $1 }' "${work}/sums")"
  if [[ ! "${value}" =~ ^[0-9a-f]{64}$ ]]
  then
    echo "The release ${tag} has no checksum for $1." >&2
    exit 1
  fi
  echo "${value}"
}

# The arguments are the template, the file to write, and the four release files.
fill()
{
  local arm intel linux_arm linux_intel
  arm="$(digest "$3")"
  intel="$(digest "$4")"
  linux_arm="$(digest "$5")"
  linux_intel="$(digest "$6")"
  sed -e "s/@VERSION@/${version}/g" -e "s/@MAC_ARM@/${arm}/" -e "s/@MAC_INTEL@/${intel}/" \
    -e "s/@LINUX_ARM@/${linux_arm}/" -e "s/@LINUX_INTEL@/${linux_intel}/" "${root}/templates/$1.in" >"${work}/$2"
}

fill presswork.rb cask \
  "presswork-${tag}-aarch64-apple-darwin.dmg" "presswork-${tag}-x86_64-apple-darwin.dmg" \
  "presswork-${tag}-aarch64-unknown-linux-gnu.AppImage" "presswork-${tag}-x86_64-unknown-linux-gnu.AppImage"
fill typst-pw.rb formula \
  "typst-pw-${tag}-aarch64-apple-darwin.tar.gz" "typst-pw-${tag}-x86_64-apple-darwin.tar.gz" \
  "typst-pw-${tag}-aarch64-unknown-linux-gnu.tar.gz" "typst-pw-${tag}-x86_64-unknown-linux-gnu.tar.gz"

mkdir -p "${root}/Casks" "${root}/Formula"
cp "${work}/cask" "${root}/Casks/presswork.rb"
cp "${work}/formula" "${root}/Formula/typst-pw.rb"
echo "The tap has Presswork ${version}."
