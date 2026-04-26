
import std/unittest

import pypathlib

const pre = "__nimpylib_test_pathlib_"

test "touch, unlink, is_file":
  let p = Path(pre+"file")
  assert not p.is_file()
  p.touch()
  check p.is_file()
  p.unlink()
  check not p.is_file()

