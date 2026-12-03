# Compiler support policy for fArgParse, checked at configure time.
#
# The three version constants below are the only lines to edit when the
# support window moves.  Policy: README.md "Supported compilers".

# gfortran older than this cannot implement documented behavior (v2 copies
# of Set/Map/Deque in gFTL).  Configure fails.
set (FARGPARSE_GFORTRAN_KNOWN_BAD_BELOW 13)
# gfortran older than this is outside the support window.  Configure warns.
set (FARGPARSE_GFORTRAN_WINDOW_MIN 14)
# ifx releases are numbered by year; older years are outside the window.
set (FARGPARSE_IFX_WINDOW_MIN_YEAR 2024)

option (FARGPARSE_ALLOW_UNSUPPORTED_COMPILER
  "Downgrade known-bad and dropped compiler errors to warnings" OFF)

function (fargparse_check_compiler_support)
  if (NOT CMAKE_Fortran_COMPILER_ID)
    return ()
  endif ()

  set (id "${CMAKE_Fortran_COMPILER_ID}")
  set (version "${CMAKE_Fortran_COMPILER_VERSION}")
  if (FARGPARSE_ALLOW_UNSUPPORTED_COMPILER)
    set (override_hint "Continuing because FARGPARSE_ALLOW_UNSUPPORTED_COMPILER is ON; containers may fail or misbehave.")
  else ()
    set (override_hint "To configure anyway, set -DFARGPARSE_ALLOW_UNSUPPORTED_COMPILER=ON; containers may then fail or misbehave.")
  endif ()

  if (id STREQUAL "GNU")
    if (version VERSION_LESS ${FARGPARSE_GFORTRAN_KNOWN_BAD_BELOW})
      set (msg "fArgParse requires gfortran ${FARGPARSE_GFORTRAN_KNOWN_BAD_BELOW} or newer; found ${version}. Older gfortran miscompiles the gFTL v2 container copies that fArgParse builds on. ${override_hint}")
      if (FARGPARSE_ALLOW_UNSUPPORTED_COMPILER)
        message (WARNING "${msg}")
      else ()
        message (FATAL_ERROR "${msg}")
      endif ()
    elseif (version VERSION_LESS ${FARGPARSE_GFORTRAN_WINDOW_MIN})
      message (WARNING "gfortran ${version} is outside fArgParse's support window (gfortran ${FARGPARSE_GFORTRAN_WINDOW_MIN} and newer) and will be dropped in the next release.")
    endif ()

  elseif (id STREQUAL "Intel")
    # Classic ifort; ifx reports IntelLLVM.
    set (msg "ifort is no longer supported by fArgParse; use ifx. ${override_hint}")
    if (FARGPARSE_ALLOW_UNSUPPORTED_COMPILER)
      message (WARNING "${msg}")
    else ()
      message (FATAL_ERROR "${msg}")
    endif ()

  elseif (id STREQUAL "IntelLLVM")
    if (version VERSION_LESS ${FARGPARSE_IFX_WINDOW_MIN_YEAR})
      message (WARNING "ifx ${version} is outside fArgParse's support window (ifx ${FARGPARSE_IFX_WINDOW_MIN_YEAR} and newer) and will be dropped in the next release.")
    endif ()
  endif ()
endfunction ()
