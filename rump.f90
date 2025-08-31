program test
use, intrinsic :: iso_fortran_env, only: real32, real64, real128, int32
implicit none
integer(int32) :: x, y, z
real(real32) :: x_r32, y_r32, z_r32
real(real64) :: x_r64, y_r64, z_r64
real(real128) :: x_r128, y_r128, z_r128

x =  77617
y =  33096
z = (1335 - 4*x**2)*y**6 + 4 * x**2 * (11*x**2*y**2 - 121*y**4 - 2) + 22*y**8
print *, z

x_r32 = real(x, kind=real32)
y_r32 = real(y, kind=real32)
z_r32 = (1335.0_real32 - 4.0_real32*x_r32**2)*y_r32**6 + 4.0_real32 * x_r32**2 * (11.0_real32*x_r32**2*y_r32**2 - 121.0_real32*y_r32**4 - 2.0_real32) + 22.0_real32*y_r32**8
print *, z_r32

x_r64 = real(x, kind=real64)
y_r64 = real(y, kind=real64)
z_r64 = (1335.0_real64 - 4.0_real64*x_r64**2)*y_r64**6 + 4.0_real64 * x_r64**2 * (11.0_real64*x_r64**2*y_r64**2 - 121.0_real64*y_r64**4 - 2.0_real64) + 22.0_real64*y_r64**8
print *, z_r64

x_r128 = real(x, kind=real128)
y_r128 = real(y, kind=real128)
z_r128 = (1335.0_real128 - 4.0_real128*x_r128**2)*y_r128**6 + 4.0_real128 * x_r128**2 * (11.0_real128*x_r128**2*y_r128**2 - 121.0_real128*y_r128**4 - 2.0_real128) + 22.0_real128*y_r128**8
print *, z_r128

end program test
