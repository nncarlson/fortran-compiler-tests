! Deallocating the enclosing object should free the allocatable component
! of each array element. Flang 22.1.5 and 23.1.7 leak the second and third
! allocations (128 and 192 bytes with default four-byte integers).
! Flang 23.1.8 also leaks. LLVM PR #224345 restricts the scalar destruction
! fast path to rank-zero components, which may fix cleanup of groups(:).
! The fix is on main but absent from 23.1.8.
! https://github.com/llvm/llvm-project/pull/224345
!   flang -g flang-20261222b.f90
!   valgrind --leak-check=full ./a.out
program array_of_groups
  implicit none

  type group
    integer, allocatable :: children(:)
  end type
  type rules
    type(group) :: groups(3)
  end type

  type(rules), allocatable :: p
  integer :: i

  allocate(p)
  do i = 1, 3
    allocate(p%groups(i)%children(16*i))
    p%groups(i)%children = i
  end do
  deallocate(p)
end program
