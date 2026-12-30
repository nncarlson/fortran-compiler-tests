!! IEEE_SET_FLAG HAS NO EFFECT
!!
!! LFortran 0.71.0-1472-g722727a564 reports support for IEEE_INEXACT,
!! but IEEE_GET_FLAG still returns false after setting the flag.
!!
!! $ lfortran lfortran-20261229c.f90
!! ERROR STOP Failed to set inexact flag
!!
!! Expected normal termination, as with gfortran 16.1.1.

program main
  use, intrinsic :: ieee_exceptions
  implicit none
  type(ieee_status_type) :: saved
  logical :: raised

  if (.not. ieee_support_flag(ieee_inexact, 0d0)) stop 77
  if (ieee_support_halting(ieee_inexact)) call ieee_set_halting_mode(ieee_inexact, .false.)
  call ieee_set_flag(ieee_inexact, .true.)
  call ieee_get_flag(ieee_inexact, raised)
  if (.not. raised) error stop 'Failed to set inexact flag'

  call ieee_get_status(saved)
  call ieee_set_flag(ieee_inexact, .false.)
  call ieee_get_flag(ieee_inexact, raised)
  if (raised) error stop 'Failed to clear inexact flag'
  call ieee_set_status(saved)
  call ieee_get_flag(ieee_inexact, raised)
  call ieee_set_flag(ieee_inexact, .false.)
  if (.not. raised) error stop 'Failed to restore inexact flag'
end program
