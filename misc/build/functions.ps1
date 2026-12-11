if ($functions_included -ne $null) {
  return
}
$functions_included=1

function download {
  $dir, $url, $tag, $patches = $args
  echo "Downloading $dir $tag"
  git clone $url $dir `
    --branch "tags/$tag" `
    --depth 1
  if ($patches.Count -eq 0) {
    return
  }
  echo "Applying $dir patches"
  foreach ($patch in $patches) {
    git -C $dir apply "../$patch"
  }
}
