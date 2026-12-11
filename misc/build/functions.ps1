if ($functions_included -ne $null) {
  return
}
$functions_included=1

function download {
  $dir, $url, $tag, $patches = $args
  $description=@(git -C $dir describe 2>$null)
  If ($description -eq $tag) {
    return
  }
  If (Test-Path "$dir") {
    echo "Removing $dir $description"
    Remove-Item $dir -Recurse -Force
  }
  echo "Downloading $dir $tag"
  git clone $url $dir `
    -c advice.detachedHead=false `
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
