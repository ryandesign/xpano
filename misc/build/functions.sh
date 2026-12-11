[ -n "$functions_included" ] && return
functions_included=1

download() {
  local dir="$1" url="$2" tag="$3"
  shift 3
  local description=$(git -C "$dir" describe 2>/dev/null)
  [ "$description" == "$tag" ] && return
  if [ -e "$dir" ]; then
    echo "Removing $dir $description"
    rm -rf "$dir"
  fi
  echo "Downloading $dir $tag"
  git clone "$url" "$dir" \
    -c advice.detachedHead=false \
    --branch "tags/$tag" \
    --depth 1 || return
  [ $# -eq 0 ] && return
  echo "Applying $dir patches"
  while [ $# -gt 0 ]; do
    git -C "$dir" apply "../$1" || return
    shift
  done
}
