!https://gcc.gnu.org/bugzilla/show_bug.cgi?id=107489

program minimal
  implicit none
  type node
    integer :: id
    type(node), allocatable :: next
  end type
  type(node), target :: a,b
  type(node), pointer :: p
  logical :: same_first, same_second
  allocate(a%next)
  allocate(a%next%next)
  a%next%next%id = 42
  b = a
  p => a%next
  same_first = associated(p,b%next)
  print *, 'same first child:', same_first
  p => a%next%next
  same_second = associated(p,b%next%next)
  print *, 'same second child:', same_second
  a%next%next%id = 17
  print *, 'copy (expected 42):', b%next%next%id
  if (same_first) stop 1
  if (same_second) stop 2
  if (b%next%next%id /= 42) stop 3
end program
