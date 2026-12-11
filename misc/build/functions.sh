[ -n "$functions_included" ] && return
functions_included=1

download() {
  local dir="$1" url="$2" tag="$3"
  shift 3
  echo "Downloading $dir $tag"
  git clone "$url" "$dir" \
    --branch "tags/$tag" \
    --depth 1 || return
  [ $# -eq 0 ] && return
  echo "Applying $dir patches"
  while [ $# -gt 0 ]; do
    git -C "$dir" apply "../$1" || return
    shift
  done
}
