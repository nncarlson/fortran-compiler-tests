! On deallocation of a box the allocatable components of its polymorphic
! item should also be deallocated. Flang 22.1.5 and 23.1.7 leak 4 bytes.
! Reported in https://github.com/llvm/llvm-project/issues/237012
!   flang -g flang-20261222a.f90
!   valgrind --leak-check=full ./a.out
program nested_allocatable
  implicit none

  type, abstract :: base
  end type
  type, extends(base) :: string
    character(:), allocatable :: text
  end type
  type box
    class(base), allocatable :: item
  end type

  type(box), pointer :: p

  allocate(p)
  allocate(string :: p%item)
  select type (v => p%item)
  type is (string)
    v%text = 'abcd'
  end select

  ! Workaround: uncomment the next statement.
  ! deallocate(p%item)
  deallocate(p)
end program
