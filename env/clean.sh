# Reset local scientific software environment additions.
#
# Usage:
#   source /home/shahi/software/env/clean.sh

_software_remove_path_entry() {
    _var_name="$1"
    _remove_prefix="$2"
    eval "_old_value=\${${_var_name}:-}"
    _new_value=""
    _old_ifs="$IFS"
    IFS=":"
    for _entry in $_old_value; do
        case "$_entry" in
            "$_remove_prefix"|"$_remove_prefix"/*|"")
                ;;
            *)
                if [ -z "$_new_value" ]; then
                    _new_value="$_entry"
                else
                    _new_value="$_new_value:$_entry"
                fi
                ;;
        esac
    done
    IFS="$_old_ifs"
    eval "export ${_var_name}=\"\$_new_value\""
}

for _prefix in /home/shahi/software/gnu /home/shahi/software/intel /home/shahi/intel/oneapi /opt/intel/oneapi; do
    _software_remove_path_entry PATH "$_prefix"
    _software_remove_path_entry LD_LIBRARY_PATH "$_prefix"
    _software_remove_path_entry LIBRARY_PATH "$_prefix"
    _software_remove_path_entry CPATH "$_prefix"
    _software_remove_path_entry PKG_CONFIG_PATH "$_prefix"
    _software_remove_path_entry CMAKE_PREFIX_PATH "$_prefix"
    _software_remove_path_entry MANPATH "$_prefix"
done

unset CC CXX FC F77 F90 MPICC MPICXX MPIFC MPIF90
unset BLAS_LIBS LAPACK_LIBS SCALAPACK_LIBS FFTW_ROOT HDF5_ROOT LIBXC_ROOT ELPA_ROOT
unset OPENBLAS_ROOT OPENMPI_ROOT MKLROOT I_MPI_ROOT ONEAPI_ROOT SOFTWARE_ENV

unset _prefix _entry _old_value _new_value _old_ifs
unset -f _software_remove_path_entry
