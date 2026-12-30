!! IEEE_SET_HALTING_MODE HAS NO EFFECT
!!
!! LFortran 0.71.0-1472-g722727a564 reports support for halting on
!! IEEE_INEXACT, but IEEE_GET_HALTING_MODE still returns false.
!!
!! $ lfortran lfortran-20261229b.f90
!! ERROR STOP Failed to enable halting on inexact
!!
!! Expected normal termination, as with gfortran 16.1.1.

program main
  use, intrinsic :: ieee_exceptions
  implicit none
  logical :: halting

  if (.not. ieee_support_halting(ieee_inexact)) stop 77
  call ieee_set_flag(ieee_inexact, .false.)
  call ieee_set_halting_mode(ieee_inexact, .true.)
  call ieee_get_halting_mode(ieee_inexact, halting)
  call ieee_set_halting_mode(ieee_inexact, .false.)
  if (.not. halting) error stop 'Failed to enable halting on inexact'
end program
