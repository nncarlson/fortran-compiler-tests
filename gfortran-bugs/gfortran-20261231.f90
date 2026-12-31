!https://gcc.gnu.org/bugzilla/show_bug.cgi?id=130242
!!
!! GCC 16.2.0: image 1 segfaults reading a remote pointer target.
!! Image 2 then hangs at the second SYNC ALL.
!! gfortran -g -fcoarray=lib gfortran-20261231.f90 -lcaf_shmem
!! GFORTRAN_NUM_IMAGES=2 timeout 5 ./a.out

program coindexed_pointer
  implicit none
  type box
    integer, pointer :: data(:)
  end type
  type(box), allocatable :: buffer[:]
  integer, target :: a(1)
  integer :: value

  if (num_images() /= 2) error stop "Run with two images"
  allocate(buffer[*])
  a = this_image()
  buffer%data => a
  sync all
  if (this_image() == 1) then
    value = buffer[2]%data(1)
    if (value /= 2) error stop "Remote read failed"
    buffer[2]%data(1) = 42
  end if
  sync all
  if (this_image() == 2 .and. a(1) /= 42) error stop "Remote write failed"
end program
