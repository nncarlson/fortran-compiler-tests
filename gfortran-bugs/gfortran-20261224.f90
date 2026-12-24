!! https://gcc.gnu.org/bugzilla/show_bug.cgi?id=129871
!!
!! SEGFAULT IN SOURCED ALLOCATION FROM A ZERO-LENGTH CLASS(*) STRING
!!
!! $ gfortran --version
!! GNU Fortran (GCC) 16.1.1 20260604
!! $ gfortran -g gfortran-20261224.f90 && ./a.out
!! SIGSEGV in __copy_character_1 at the ALLOCATE statement.
!!
!! Expect a zero-length character scalar and normal termination.
!! The program runs correctly with NAG 7.2 (build 7245).

program main
  implicit none
  call copy('')
contains
  subroutine copy(src)
    class(*), intent(in) :: src
    class(*), allocatable :: dst
    allocate(dst, source=src)
    select type (dst)
    type is (character(*))
      if (len(dst) /= 0) error stop 1
    class default
      error stop 2
    end select
  end subroutine
end program
