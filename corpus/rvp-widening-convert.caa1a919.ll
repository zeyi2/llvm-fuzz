; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+experimental-p,+m,+zbb,+zicsr -O2 -code-model=small
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i128 170141183460469231731687303715884105727
@G.1 = global i128 -170141183460469231731687303715884105728

declare <4 x i16> @test_pwcvt_v4i8(<4 x i8>)

declare <2 x i32> @test_pwcvt_v2i16(<2 x i16>)

define <4 x i16> @test_pwcvtu_v4i8(<4 x i8> %a) {
  %LGV = load i128, ptr @G, align 4
  %res = zext <4 x i8> %a to <4 x i16>
  %B = udiv i128 %LGV, -1
  store i128 %B, ptr @G.1, align 4
  ret <4 x i16> %res
}

declare <2 x i32> @test_pwcvtu_v2i16(<2 x i16>)

declare <4 x i16> @test_pwcvth_v4i8(<4 x i8>)

declare <2 x i32> @test_pwcvth_v2i16(<2 x i16>)
