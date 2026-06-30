# GNU scientific software environment.
#
# Usage:
#   source /home/shahi/software/env/gnu.sh

source /home/shahi/software/env/clean.sh

export SOFTWARE_ENV=gnu
export SOFTWARE_ROOT=/home/shahi/software
export GNU_SOFTWARE_ROOT=/home/shahi/software/gnu

export OPENMPI_ROOT="$GNU_SOFTWARE_ROOT/openmpi-5.0.6"
export OPENBLAS_ROOT="$GNU_SOFTWARE_ROOT/OpenBLAS-0.3.28/openblas"
export FFTW_ROOT="$GNU_SOFTWARE_ROOT/fftw-3.3.10"
export HDF5_ROOT="$GNU_SOFTWARE_ROOT/hdf5-1.14.5/hdf5"
export LIBXC_ROOT="$GNU_SOFTWARE_ROOT/libxc-7.0.0"
export ELPA_ROOT="$GNU_SOFTWARE_ROOT/elpa-release_2024_05_001"
export WIENROOT="$GNU_SOFTWARE_ROOT/WIEN2k"
export SCRATCH="/home/shahi/scratch/wien2k"
export STRUCTEDIT_PATH="$WIENROOT/SRC_structeditor/bin"
export SCITOOLS_VENV="$SOFTWARE_ROOT/venvs/scitools"
export VASP_ROOT="$GNU_SOFTWARE_ROOT/VASP/VASP/vasp.6.5.1"
export QE74_ROOT="$GNU_SOFTWARE_ROOT/q-e-qe-7.4/qe"
export SHENGBTE_ROOT="$GNU_SOFTWARE_ROOT/ShengBTE-v1.5.1-9e10333/ShengBTE"
export THIRDORDER_ROOT="$GNU_SOFTWARE_ROOT/thirdorder-v1.1.3-5b1d904/thirdorder"
export DFTD3_ROOT="$GNU_SOFTWARE_ROOT/dftd3_install"
export ATOMKIT_ROOT="$GNU_SOFTWARE_ROOT/atomkit.0.9.0.linux.x64/atomkit.0.9.0"
export VASPKIT_ROOT="$GNU_SOFTWARE_ROOT/vaspkit.1.5.1.linux.x64/vaspkit.1.5.1"
export FULLPROF_ROOT="$GNU_SOFTWARE_ROOT/FullProf_Suite"

export CC=gcc
export CXX=g++
export FC=gfortran
export F77=gfortran
export F90=gfortran
export MPICC="$OPENMPI_ROOT/bin/mpicc"
export MPICXX="$OPENMPI_ROOT/bin/mpicxx"
export MPIFC="$OPENMPI_ROOT/bin/mpifort"
export MPIF90="$OPENMPI_ROOT/bin/mpif90"

export PATH="$SCITOOLS_VENV/bin:$OPENMPI_ROOT/bin:$GNU_SOFTWARE_ROOT/QE7.5/bin:$QE74_ROOT/bin:$GNU_SOFTWARE_ROOT/wannier90-3.1.0:$GNU_SOFTWARE_ROOT/wannier90-3.1.0-mpi:$GNU_SOFTWARE_ROOT/wanniertools/bin:$VASP_ROOT/bin:$VASPKIT_ROOT/bin:$ATOMKIT_ROOT/bin:$SHENGBTE_ROOT:$THIRDORDER_ROOT:$DFTD3_ROOT:$FULLPROF_ROOT:$FULLPROF_ROOT/_internal:$WIENROOT:$STRUCTEDIT_PATH:$WIENROOT/SRC_IRelast/script-elastic:$PATH"
export LD_LIBRARY_PATH="$OPENMPI_ROOT/lib:$OPENBLAS_ROOT/lib:$FFTW_ROOT/lib:$HDF5_ROOT/lib:$LIBXC_ROOT/lib:$ELPA_ROOT/lib:${LD_LIBRARY_PATH:-}"
export LIBRARY_PATH="$OPENBLAS_ROOT/lib:$FFTW_ROOT/lib:$HDF5_ROOT/lib:$LIBXC_ROOT/lib:$ELPA_ROOT/lib:${LIBRARY_PATH:-}"
export CPATH="$OPENMPI_ROOT/include:$OPENBLAS_ROOT/include:$FFTW_ROOT/include:$HDF5_ROOT/include:$LIBXC_ROOT/include:$ELPA_ROOT/include:${CPATH:-}"
export PYTHONPATH="$THIRDORDER_ROOT:${PYTHONPATH:-}"
export PKG_CONFIG_PATH="$OPENMPI_ROOT/lib/pkgconfig:$OPENBLAS_ROOT/lib/pkgconfig:$FFTW_ROOT/lib/pkgconfig:$HDF5_ROOT/lib/pkgconfig:$LIBXC_ROOT/lib/pkgconfig:$ELPA_ROOT/lib/pkgconfig:${PKG_CONFIG_PATH:-}"
export CMAKE_PREFIX_PATH="$OPENMPI_ROOT:$OPENBLAS_ROOT:$FFTW_ROOT:$HDF5_ROOT:$LIBXC_ROOT:$ELPA_ROOT:${CMAKE_PREFIX_PATH:-}"

export BLAS_LIBS="-L$OPENBLAS_ROOT/lib -lopenblas"
export LAPACK_LIBS="-L$OPENBLAS_ROOT/lib -lopenblas"
export SCALAPACK_LIBS="-L$GNU_SOFTWARE_ROOT/scalapack-2.2.0 -lscalapack"

# ── CPU affinity: DFT work stays on E-cores 17-24 (Linux indices 16-23) ──────
export DFT_CPU_CORES="16-23"
export OMP_NUM_THREADS=8
export GOMP_CPU_AFFINITY="16-23"    # pins GNU OpenMP threads to E-cores
export NUMEXPR_NUM_THREADS=8        # NumPy/SciPy expression engine cap
# DFT_MPIRUN: picked up by Python scripts (RUN_QE.py etc) via subprocess
export DFT_MPIRUN="taskset -c 16-23 mpirun --bind-to none"

# Wrap mpirun shell function: covers direct bash invocations
# --bind-to none prevents OpenMPI from overriding the taskset CPU restriction
mpirun() { taskset -c 16-23 "$(command -v mpirun)" --bind-to none "$@"; }
export -f mpirun

# Generic hard-pin wrapper for serial binaries (vasp_std, btp2, thirdorder, etc.)
dft-run() { taskset -c 16-23 "$@"; }
export -f dft-run

echo "Loaded GNU scientific environment from $GNU_SOFTWARE_ROOT"
echo "  CPU affinity: cores 17-24 (indices 16-23) | OMP_NUM_THREADS=$OMP_NUM_THREADS"
