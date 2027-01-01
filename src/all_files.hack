/** portable-hack-ast-linters-server is MIT licensed, see /LICENSE. */
namespace HTL\PhaLintersServer;

use namespace HH\Lib\{Keyset, Str, Vec};
use namespace HTL\HH4Shim;
use function glob, is_file;

function all_files(
  string $project_root,
  keyset<string> $base_directories,
  int $directory_search_depth,
)[defaults]: keyset<string> {
  return Vec\map(
    $base_directories,
    $dir ==> Vec\range(0, $directory_search_depth)
      |> Vec\map(
        $$,
        $stars ==> glob(
          $project_root.'/'.$dir.Str\repeat('/*', $stars).'/*.hack',
        ) as vec<_>,
      ),
  )
    |> Vec\flatten($$)
    |> Vec\flatten($$)
    |> Vec\map($$, $x ==> $x as string)
    |> Vec\filter($$, $path ==> HH4Shim\to_mixed(is_file($path)) as bool)
    |> Keyset\sort($$);
}
