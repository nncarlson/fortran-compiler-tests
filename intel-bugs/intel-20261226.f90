!! UNINITIALIZED READ DURING LIST-DIRECTED REAL INPUT
!!
!! ifx 2026.3.0 at -O0 and -O3
!!
!! $ ifx -g -O0 intel-20261226.f90
!! $ valgrind --track-origins=yes ./a.out
!!
!! The internal file text(:4) is fully initialized. The conversion returns
!! the correct value, but Valgrind reports two uses of uninitialized data
!! in cvtas_a_to_t. Setting text(5:5) = ' ' before the READ eliminates both
!! warnings, suggesting the runtime reads one character past the substring.
!!

program example
  implicit none
  character(:), allocatable :: text
  double precision :: value
  integer :: ios
  allocate(character(129) :: text)
  text(:4) = '1.25'
  read(text(:4),*,round='nearest',iostat=ios) value
  if (ios /= 0) error stop 1
  if (value /= 1.25d0) error stop 2
end program
