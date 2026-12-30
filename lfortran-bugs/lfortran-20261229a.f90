!! IEEE_SET_ROUNDING_MODE HAS NO EFFECT
!!
!! LFortran 0.71.0-1472-g722727a564 reports support for downward rounding,
!! but IEEE_GET_ROUNDING_MODE still returns IEEE_NEAREST.
!!
!! $ lfortran lfortran-20261229a.f90
!! ERROR STOP Failed to set downward rounding
!!
!! Expected normal termination, as with gfortran 16.1.1.

program main
  use, intrinsic :: ieee_arithmetic
  implicit none
  type(ieee_round_type) :: mode
  type(ieee_modes_type) :: saved

  if (.not. ieee_support_rounding(ieee_down, 0d0)) stop 77
  call ieee_set_rounding_mode(ieee_down)
  call ieee_get_rounding_mode(mode)
  if (mode /= ieee_down) error stop 'Failed to set downward rounding'

  call ieee_get_modes(saved)
  call ieee_set_rounding_mode(ieee_nearest)
  call ieee_get_rounding_mode(mode)
  if (mode /= ieee_nearest) error stop 'Failed to set nearest rounding'
  call ieee_set_modes(saved)
  call ieee_get_rounding_mode(mode)
  if (mode /= ieee_down) error stop 'Failed to restore downward rounding'
end program
