Real documentation is sorely needed here.

## Example: (from pFUnit)

```f90
 use fArgParse

 type(ArgParser), target :: parser
 type (StringUnlimitedMap) :: options
 logical :: debug

 ...
 
 parser = ArgParser()
 call parser%add_argument('-d', '-v', '--debug', '--verbose', action='store_true', &
      & help='make output more verbose')

 call parser%add_argument('-f', '--filter', action='store', &
      & help='only run tests that match pattern')
 
 call parser%add_argument('-o', '--output', action='store', &
      & help='only run tests that match pattern')

 call parser%add_argument('-r', '--runner', action='store', default='TestRunner', &
      & help='use non-default runner run tests')

 call parser%add_argument('-s', '--skip', type='integer', &
      & dest='n_skip', action='store', default=0, &
      & help='skip the first n_skip tests; only used with RemoteRunner')

 call parser%add_argument('-t', '--tap', type='string', &
      & dest='tap_file', action='store', default=0, &
      & help='add a TAP listener and send results to file name')

 ...
 option => options%at('debug')
 if (associated(option)) then
    call cast(option, debug)
    if (debug) call runner%add_listener(DebugListener(unit))
 end if

```

### Buit in help:

```script
./my_exe -h
 usage: ./tests/Vector/vector_tests [-h][-d][-f FILTER][-o OUTPUT][-r RUNNER][-s N_SKIP][-t TAP_FILE]
  
 optional arguments:
  -h, --help                 This message.
  -d, --debug, --verbose     make output more verbose
  -f, --filter               only run tests that match pattern
  -o, --output               only run tests that match pattern
  -r, --runner               use non-default runner run tests
  -s, --skip                 skip the first n_skip tests; only used with RemoteRunner
  -t, --tap                  add a TAP listener and send results to file name
```

# Supported compilers

fArgParse follows the compiler policy of
[gFTL](https://github.com/Goddard-Fortran-Ecosystem/gFTL#supported-compilers),
which it builds on; the canonical text will be the GFE repository's
`COMPILER_SUPPORT.md`.

| Compiler | Tested (in CI) | Supported (in the window, not in CI) | Best effort |
|---|---|---|---|
| gfortran | 14, 15, 16 (Linux, macOS; Windows with 15) | | 13 (warns at configure) |
| Intel ifx | 2025.3 (Linux and Windows) | the other releases of the 3 most recent years (2024, 2025, 2026) | older releases |
| LLVM flang | 23 (Linux and macOS) | | older releases |
| NAG | | used internally only, so there is no window | |
| NVHPC | | | build only in CI (beta) |

* Dropping a compiler takes two releases: the first warns at configure
  time, the next one makes configure fail.  Use
  `-DFARGPARSE_ALLOW_UNSUPPORTED_COMPILER=ON` to configure anyway.
* gfortran 12 and older are known-bad (gFTL's v2 container copies are
  wrong), so configure fails.
* ifort is no longer supported; use ifx.
* ifx 2026.1 is known-bad for gFTL and is not used in CI; configure does
  not refuse it.
