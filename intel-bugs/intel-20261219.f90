!! INCORRECT RESULT
!!
!! ifx 2025.3.2, 2026.0.0, 2026.1.1 and 2026.2.0 at -O0 and -O2
!!
!! $ ifx -O0 intel-20261219.f90
!! $ ./a.out
!! destination is unallocated
!!
!! The structure constructor should copy the allocated character component
!! of x%item into y%text. Making item nonallocatable and removing the
!! allocate statement avoids the bug. Direct assignment also works.
!!
program test
  implicit none

  type string
    character(:), allocatable :: text
  end type
  type container
    type(string), allocatable :: item
  end type

  type(container) :: x
  type(string) :: y

  allocate(x%item)
  x%item%text = 'abc'
  if (.not.allocated(x%item%text)) error stop 'source is unallocated'

  ! Workaround: y%text = x%item%text
  y = string(x%item%text)

  if (.not.allocated(y%text)) error stop 'destination is unallocated'
  if (y%text /= 'abc') error stop 'incorrect value'
end program
