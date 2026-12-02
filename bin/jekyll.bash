#!/usr/bin/env bash
#
# ALWAYS use `serve` with `--host 0.0.0.0`
#
DIR="$(realpath "${BASH_SOURCE%/*}")"

docker run --rm -ti \
           -v "${DIR}/..:/srv/jekyll" \
           -p 4000:4000 \
           --tmpfs "/srv/jekyll/.jekyll-cache" \
           --tmpfs "/srv/jekyll/_site" \
           "jekyll/jekyll:pages" \
           jekyll "$@"
