#!/usr/bin/env bash

set -euo pipefail

GH_REPO="https://github.com/gitkb/meta"
TOOL_NAME="meta"
TOOL_TEST="meta --version"

fail() {
	echo -e "asdf-$TOOL_NAME: $*"
	exit 1
}

curl_opts=(-fsSL)

if [ -n "${GITHUB_API_TOKEN:-}" ]; then
	curl_opts=("${curl_opts[@]}" -H "Authorization: token $GITHUB_API_TOKEN")
fi

sort_versions() {
	sed 'h; s/[+-]/./g; s/.p\([[:digit:]]\)/.z\1/; s/$/.z/; G; s/\n/ /' |
		LC_ALL=C sort -t. -k 1,1 -k 2,2n -k 3,3n -k 4,4n -k 5,5n | awk '{print $2}'
}

list_all_versions() {
	# Only list versions released on or after 2022-01-01; pre-2022 tags are not meta releases.
	# Tags carry no dates, so the GitHub releases API (published_at) is the source of truth.
	curl "${curl_opts[@]}" "https://api.github.com/repos/gitkb/meta/releases?per_page=100" |
		jq -r '.[] | select(.published_at >= "2022-01-01") | .tag_name' |
		sed 's/^v//'
}

# Print the release OS name (darwin|linux) for the current host. Fails on unsupported platforms.
get_platform() {
	local platform
	platform="$(uname | tr '[:upper:]' '[:lower:]')"
	case "$platform" in
	darwin | linux) printf "%s" "$platform" ;;
	*) fail "Unsupported platform '$platform'. Only darwin and linux are supported." ;;
	esac
}

# Print the release arch name (x64|arm64) for the current host. Fails on unsupported architectures.
get_arch() {
	local arch
	arch="$(uname -m)"
	case "$arch" in
	x86_64 | amd64) printf "x64" ;;
	aarch64 | arm64) printf "arm64" ;;
	*) fail "Unsupported architecture '$arch'. Only x86_64/amd64 and aarch64/arm64 are supported." ;;
	esac
}

download_release() {
	local version platform arch filename url
	version="$1"
	platform="$2"
	arch="$3"
	filename="$4"

	# Release assets are named meta-<platform>-<arch>.tar.gz
	url="$GH_REPO/releases/download/v${version}/meta-${platform}-${arch}.tar.gz"
	echo "* Downloading $TOOL_NAME release $version..."
	set -x
	curl "${curl_opts[@]}" -o "$filename" -C - "$url" || fail "Could not download $url"
}

install_version() {
	local install_type="$1"
	local version="$2"
	local install_path="${3%/bin}/bin"

	if [ "$install_type" != "version" ]; then
		fail "asdf-$TOOL_NAME supports release installs only"
	fi

	(
		mkdir -p "$install_path"
		cp -r "$ASDF_DOWNLOAD_PATH"/* "$install_path"

		# TODO: Assert meta executable exists.
		local tool_cmd
		tool_cmd="$(echo "$TOOL_TEST" | cut -d' ' -f1)"
		test -x "$install_path/$tool_cmd" || fail "Expected $install_path/$tool_cmd to be executable."

		echo "$TOOL_NAME $version installation was successful!"
	) || (
		rm -rf "$install_path"
		fail "An error occurred while installing $TOOL_NAME $version."
	)
}
