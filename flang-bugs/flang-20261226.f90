! Defined assignment leaks the string in the temporary copy of the RHS
! even though both items are explicitly deallocated. Flang 22.1.5,
! 23.1.7 and 23.1.8 leak 4 bytes in _FortranAAssignTemporary.
! Likely related to https://github.com/llvm/llvm-project/issues/237012
!   flang -g flang-20261226.f90
!   valgrind --leak-check=full ./a.out
module boxes
  implicit none

  type, abstract :: base
  end type
  type, extends(base) :: string
    character(:), allocatable :: text
  end type
  type box
    class(base), allocatable :: item
  contains
    procedure :: assign
    generic :: assignment(=) => assign
  end type

contains

  subroutine assign(lhs,rhs)
    class(box), intent(out) :: lhs
    type(box), intent(in) :: rhs
    allocate(lhs%item,source=rhs%item)
  end subroutine

end module

program defined_assignment
  use boxes
  implicit none
  type(box) :: a,b

  allocate(a%item,source=string('abcd'))
  ! Workaround: replace the next statement with call b%assign(a).
  b = a
  deallocate(a%item,b%item)
end program
