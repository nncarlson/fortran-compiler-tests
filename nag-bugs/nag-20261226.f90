!! INVALID STACK READ ON ENTRY TO A FINAL SUBROUTINE WITH -C=calls
!!
!! NAG 7.2 builds 7245 and 7256 on x86-64 Linux. Both tests in CHECK
!! succeed and the program terminates normally. Valgrind reports an
!! invalid read of size 8 in DESTROY, 168 bytes below the stack pointer.
!! The generated call check reads __NAGf90_procref, which still points
!! into the stack frame of CHECK after that procedure has returned.
!!
!! $ nagfor -g -C=calls nag-20261226.f90
!! $ valgrind --error-exitcode=1 ./a.out
!!
!! Also occurs with -C=all. No error with -g alone.

module example
  implicit none
  type item
    integer :: n = 3
  contains
    procedure :: matches
    final :: destroy
  end type
contains
  logical function matches(this, text)
    class(item), intent(in) :: this
    character(*), intent(in) :: text
    matches = len(text) == this%n
  end function

  subroutine destroy(x)
    type(item), intent(inout) :: x
    x%n = 0
  end subroutine

  subroutine check(x)
    type(item), intent(in) :: x
    if (x%matches("ab")) error stop 1
    if (.not.x%matches(repeat("a",x%n))) error stop 2
  end subroutine
end module

program main
  use example
  implicit none
  class(item), allocatable :: x

  allocate(x)
  call check(x)
  deallocate(x)
end program
