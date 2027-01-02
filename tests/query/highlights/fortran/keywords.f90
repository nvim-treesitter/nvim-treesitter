program p
  use iso_c_binding, only: c_int
!                    ^^^^ @keyword.import
  integer :: select
!            ^^^^^^ @variable
  select case (select)
! ^^^^^^ @keyword.conditional
!        ^^^^ @keyword.conditional
!              ^^^^^^ @variable
  case (1)
! ^^^^ @keyword.conditional
  end select
!     ^^^^^^ @keyword.conditional
end program
