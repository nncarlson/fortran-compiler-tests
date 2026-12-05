!! WRONG RESULTS
!!
!! A zero-length substring with variable bounds is passed to an OPTIONAL
!! CHARACTER dummy argument. PRESENT should be true and LEN should be zero.
!! See Fortran 2018, section 15.5.2.12.
!!
!! $ nagfor -O3 nag-20261205.f90 && ./a.out
!! NAG Fortran Compiler Release 7.2(Shin-Urayasu) Build 7245
!! [NAG Fortran Compiler normal termination]
!! ERROR STOP: zero-length substring was treated as absent

program main
  implicit none
  character(4) :: text = 'abcd'
  integer :: first, last

  first = 2
  last = 1
  call check(text(first:last))

contains

  subroutine check(value)
    character(*), optional, intent(in) :: value

    if (.not. present(value)) error stop 'zero-length substring was treated as absent'
    if (len(value) /= 0) error stop 'expected a zero-length substring'
  end subroutine check

end program main
