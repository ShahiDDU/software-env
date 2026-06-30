# Intel oneAPI scientific software environment.
#
# Usage:
#   source /home/shahi/software/env/intel-oneapi.sh

source /home/shahi/software/env/clean.sh

export SOFTWARE_ENV=intel-oneapi
export SOFTWARE_ROOT=/home/shahi/software
export INTEL_SOFTWARE_ROOT=/home/shahi/software/intel
export INTEL_PREFIX=/home/shahi/software/intel/prefix
export ONEAPI_ROOT=/home/shahi/intel/oneapi
export INTEL_WANNIER90_ROOT="$INTEL_SOFTWARE_ROOT/wannier90-qe-7.5"
export INTEL_VASP_ROOT="$INTEL_SOFTWARE_ROOT/VASP/vasp.6.5.1"

if [ -f "$ONEAPI_ROOT/setvars.sh" ]; then
    # shellcheck disable=SC1091
    source "$ONEAPI_ROOT/setvars.sh" --force >/dev/null
else
    echo "Intel oneAPI is not installed at $ONEAPI_ROOT yet."
    echo "Install Intel oneAPI Base Toolkit and HPC Toolkit, then source this file again."
fi

export CC=icx
export CXX=icpx
export FC=ifx
export F77=ifx
export F90=ifx
export MPICC=mpiicx
export MPICXX=mpiicpx
export MPIFC=mpiifx
export MPIF90=mpiifx

export PATH="$INTEL_VASP_ROOT/bin:$INTEL_PREFIX/bin:$INTEL_SOFTWARE_ROOT/bin:$INTEL_SOFTWARE_ROOT/QE7.5/bin:$INTEL_WANNIER90_ROOT/bin:$INTEL_SOFTWARE_ROOT/wanniertools/bin:$PATH"
export LD_LIBRARY_PATH="$INTEL_PREFIX/lib:$INTEL_PREFIX/lib64:$INTEL_SOFTWARE_ROOT/lib:$INTEL_SOFTWARE_ROOT/lib64:$INTEL_WANNIER90_ROOT/lib:${LD_LIBRARY_PATH:-}"
export LIBRARY_PATH="$INTEL_PREFIX/lib:$INTEL_PREFIX/lib64:$INTEL_SOFTWARE_ROOT/lib:$INTEL_SOFTWARE_ROOT/lib64:$INTEL_WANNIER90_ROOT/lib:${LIBRARY_PATH:-}"
export CPATH="$INTEL_PREFIX/include:$INTEL_SOFTWARE_ROOT/include:${CPATH:-}"
export PKG_CONFIG_PATH="$INTEL_PREFIX/lib/pkgconfig:$INTEL_PREFIX/lib64/pkgconfig:$INTEL_SOFTWARE_ROOT/lib/pkgconfig:$INTEL_SOFTWARE_ROOT/lib64/pkgconfig:${PKG_CONFIG_PATH:-}"
export CMAKE_PREFIX_PATH="$INTEL_PREFIX:$INTEL_SOFTWARE_ROOT:${CMAKE_PREFIX_PATH:-}"

if [ -n "${MKLROOT:-}" ]; then
    export BLAS_LIBS="-L$MKLROOT/lib/intel64 -lmkl_intel_lp64 -lmkl_sequential -lmkl_core -lpthread -lm -ldl"
    export LAPACK_LIBS="$BLAS_LIBS"
    export SCALAPACK_LIBS="-L$MKLROOT/lib/intel64 -lmkl_scalapack_lp64 -lmkl_blacs_intelmpi_lp64 $BLAS_LIBS"
fi

# ── CPU affinity: DFT work stays on E-cores 17-24 (Linux indices 16-23) ──────
export DFT_CPU_CORES="16-23"
export OMP_NUM_THREADS=8
export MKL_NUM_THREADS=8                    # caps MKL parallel threads
export KMP_AFFINITY=granularity=core,compact # Intel OMP threads compact within pinned domain
export I_MPI_PIN=1                           # enable Intel MPI pinning
export I_MPI_PIN_PROCESSOR_LIST=16-23        # pin MPI ranks to E-cores 16-23
# DFT_MPIRUN: picked up by Python scripts (RUN_QE.py etc) via subprocess
export DFT_MPIRUN="taskset -c 16-23 mpirun --bind-to none"

# Wrap mpirun shell function: covers direct bash invocations
# --bind-to none prevents Intel MPI from overriding the taskset CPU restriction
mpirun() { taskset -c 16-23 "$(command -v mpirun)" --bind-to none "$@"; }
export -f mpirun

# Generic hard-pin wrapper for serial binaries
dft-run() { taskset -c 16-23 "$@"; }
export -f dft-run

echo "Loaded Intel oneAPI scientific environment from $INTEL_SOFTWARE_ROOT"
echo "  CPU affinity: cores 17-24 (indices 16-23) | OMP_NUM_THREADS=$OMP_NUM_THREADS"
