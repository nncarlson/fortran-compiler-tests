!! SEGMENTATION FAULT IN DEFINED ASSIGNMENT
!!
!! The right-hand side contains a rank-2 unlimited polymorphic allocatable
!! array whose elements have an allocated component. The assignment
!! procedure only queries the size of the array. The program should
!! terminate normally with n = 1.
!!
!! Replacing "n = x" with "call get_size(n, x)" works. The program also
!! works if the array is rank 1 or is declared TYPE(item) instead of CLASS(*).
!!
!! $ nagfor nag-20261225.f90 && ./a.out
!! NAG Fortran Compiler Release 7.2(Shin-Urayasu) Build 7245
!! [NAG Fortran Compiler normal termination]
!! Segmentation fault (core dumped)

program main
  implicit none
  type item
    integer, allocatable :: data
  end type
  type box
    class(*), allocatable :: a(:,:)
  end type
  interface assignment(=)
    procedure get_size
  end interface
  type(item) :: input(1,1)
  type(box) :: x
  integer :: n

  input(1,1)%data = 1
  x%a = input
  n = x
  if (n /= 1) error stop 'wrong size'

contains

  subroutine get_size(lhs, rhs)
    integer, intent(out) :: lhs
    type(box), intent(in) :: rhs

    lhs = size(rhs%a)
  end subroutine

end program main
